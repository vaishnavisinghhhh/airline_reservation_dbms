
CREATE DATABASE IF NOT EXISTS AirlineReservationDB;
USE AirlineReservationDB;


CREATE TABLE IF NOT EXISTS Airline (
    airline_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(60),
    contact_no VARCHAR(20)
);


CREATE TABLE IF NOT EXISTS Airport (
    airport_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(80) NOT NULL,
    country VARCHAR(60) NOT NULL,
    code CHAR(3) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS Aircraft (
    aircraft_id INT PRIMARY KEY,
    model VARCHAR(80) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    manufacturer VARCHAR(80)
);


CREATE TABLE IF NOT EXISTS Flight (
    flight_id INT PRIMARY KEY,
    airline_id INT NOT NULL,
    flight_number VARCHAR(12) NOT NULL,
    type VARCHAR(30),
    status VARCHAR(20),

    FOREIGN KEY (airline_id)
        REFERENCES Airline(airline_id)
);


CREATE TABLE IF NOT EXISTS Flight_Schedule (
    schedule_id INT PRIMARY KEY,
    flight_id INT NOT NULL,
    aircraft_id INT NOT NULL,
    departure_airport_id INT NOT NULL,
    arrival_airport_id INT NOT NULL,
    flight_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),

    FOREIGN KEY (flight_id)
        REFERENCES Flight(flight_id),

    FOREIGN KEY (aircraft_id)
        REFERENCES Aircraft(aircraft_id),

    FOREIGN KEY (departure_airport_id)
        REFERENCES Airport(airport_id),

    FOREIGN KEY (arrival_airport_id)
        REFERENCES Airport(airport_id)
);


CREATE TABLE IF NOT EXISTS Seat (
    seat_id INT PRIMARY KEY,
    aircraft_id INT NOT NULL,
    seat_no VARCHAR(5) NOT NULL,
    seat_class VARCHAR(20) NOT NULL,
    fare_type VARCHAR(30),

    UNIQUE (aircraft_id, seat_no),

    FOREIGN KEY (aircraft_id)
        REFERENCES Aircraft(aircraft_id)
);


CREATE TABLE IF NOT EXISTS Passenger (
    passenger_id INT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    dob DATE,
    gender VARCHAR(20),
    contact_no VARCHAR(20) NOT NULL
);


CREATE TABLE IF NOT EXISTS Booking (
    booking_id INT PRIMARY KEY,
    passenger_id INT NOT NULL,
    booking_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL
        CHECK (total_amount >= 0),
    contact_no VARCHAR(20),

    FOREIGN KEY (passenger_id)
        REFERENCES Passenger(passenger_id)
);


CREATE TABLE IF NOT EXISTS Ticket (
    ticket_id INT PRIMARY KEY,
    booking_id INT NOT NULL,
    schedule_id INT NOT NULL,
    seat_id INT NOT NULL,
    fare DECIMAL(10,2) NOT NULL CHECK (fare >= 0),
    ticket_status VARCHAR(20) NOT NULL,

    UNIQUE (schedule_id, seat_id),

    FOREIGN KEY (booking_id)
        REFERENCES Booking(booking_id),

    FOREIGN KEY (schedule_id)
        REFERENCES Flight_Schedule(schedule_id),

    FOREIGN KEY (seat_id)
        REFERENCES Seat(seat_id)
);


CREATE TABLE IF NOT EXISTS Payment (
    payment_id INT PRIMARY KEY,
    booking_id INT NOT NULL,
    payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    method VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    transaction_ref VARCHAR(50) NOT NULL UNIQUE,

    FOREIGN KEY (booking_id)
        REFERENCES Booking(booking_id)
);


CREATE TABLE IF NOT EXISTS Crew_Member (
    crew_id INT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    role VARCHAR(40) NOT NULL,
    contact_no VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Baggage (
    baggage_id INT PRIMARY KEY,
    ticket_id INT NOT NULL,
    weight_kg DECIMAL(6,2) NOT NULL
        CHECK (weight_kg > 0),
    type VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (ticket_id)
        REFERENCES Ticket(ticket_id)
);


CREATE TABLE IF NOT EXISTS Schedule_Crew (
    schedule_id INT NOT NULL,
    crew_id INT NOT NULL,
    assigned_role VARCHAR(40),

    PRIMARY KEY (schedule_id, crew_id),

    FOREIGN KEY (schedule_id)
        REFERENCES Flight_Schedule(schedule_id),

    FOREIGN KEY (crew_id)
        REFERENCES Crew_Member(crew_id)
);


INSERT INTO Airline
    (airline_id, name, country, contact_no)
VALUES
    (1, 'SkyWays Air', 'India', '1800123000');

INSERT INTO Airport
    (airport_id, name, city, country, code)
VALUES
    (10, 'Indira Gandhi International', 'Delhi', 'India', 'DEL'),
    (20, 'Chhatrapati Shivaji Maharaj International',
     'Mumbai', 'India', 'BOM');

INSERT INTO Aircraft
    (aircraft_id, model, capacity, manufacturer)
VALUES
    (100, 'Airbus A320', 180, 'Airbus');

INSERT INTO Flight
    (flight_id, airline_id, flight_number, type, status)
VALUES
    (1000, 1, 'SW101', 'Domestic', 'Active');

INSERT INTO Flight_Schedule
    (schedule_id, flight_id, aircraft_id,
     departure_airport_id, arrival_airport_id,
     flight_date, departure_time, arrival_time,
     status, price)
VALUES
    (5000, 1000, 100, 10, 20,
     '2026-12-01', '09:00:00', '11:10:00',
     'Scheduled', 5500.00);

INSERT INTO Seat
    (seat_id, aircraft_id, seat_no, seat_class, fare_type)
VALUES
    (700, 100, '12A', 'Economy', 'Standard');

INSERT INTO Passenger
    (passenger_id, name, dob, gender, contact_no)
VALUES
    (2000, 'Aarav Sharma', '2001-04-12',
     'Male', '9876500001');

INSERT INTO Booking
    (booking_id, passenger_id, booking_date,
     status, total_amount, contact_no)
VALUES
    (3000, 2000, '2026-11-10 10:00:00',
     'Confirmed', 5500.00, '9876500001');

INSERT INTO Ticket
    (ticket_id, booking_id, schedule_id,
     seat_id, fare, ticket_status)
VALUES
    (4000, 3000, 5000, 700, 5500.00, 'Confirmed');

INSERT INTO Payment
    (payment_id, booking_id, payment_date,
     amount, method, status, transaction_ref)
VALUES
    (6000, 3000, '2026-11-10 10:05:00',
     5500.00, 'UPI', 'Successful', 'TXN-0001');

INSERT INTO Crew_Member
    (crew_id, name, role, contact_no)
VALUES
    (8000, 'Riya Kapoor', 'Cabin Crew', '9876500002');

INSERT INTO Baggage
    (baggage_id, ticket_id, weight_kg, type, status)
VALUES
    (9000, 4000, 15.50, 'Checked', 'Accepted');

INSERT INTO Schedule_Crew
    (schedule_id, crew_id, assigned_role)
VALUES
    (5000, 8000, 'Cabin Crew');


SHOW TABLES;

DESCRIBE Airline;
DESCRIBE Airport;
DESCRIBE Aircraft;
DESCRIBE Flight;
DESCRIBE Flight_Schedule;
DESCRIBE Seat;
DESCRIBE Passenger;
DESCRIBE Booking;
DESCRIBE Ticket;
DESCRIBE Payment;
DESCRIBE Crew_Member;
DESCRIBE Baggage;
DESCRIBE Schedule_Crew;


SELECT * FROM Airline;
SELECT * FROM Airport;
SELECT * FROM Aircraft;
SELECT * FROM Flight;
SELECT * FROM Flight_Schedule;
SELECT * FROM Seat;
SELECT * FROM Passenger;
SELECT * FROM Booking;
SELECT * FROM Ticket;
SELECT * FROM Payment;
SELECT * FROM Crew_Member;
SELECT * FROM Baggage;
SELECT * FROM Schedule_Crew;


SELECT
    p.name AS passenger_name,
    b.booking_id,
    t.ticket_id,
    f.flight_number,
    fs.flight_date,
    dep.code AS from_airport,
    arr.code AS to_airport,
    t.fare
FROM Passenger p
JOIN Booking b
    ON b.passenger_id = p.passenger_id
JOIN Ticket t
    ON t.booking_id = b.booking_id
JOIN Flight_Schedule fs
    ON fs.schedule_id = t.schedule_id
JOIN Flight f
    ON f.flight_id = fs.flight_id
JOIN Airport dep
    ON dep.airport_id = fs.departure_airport_id
JOIN Airport arr
    ON arr.airport_id = fs.arrival_airport_id;


SELECT
    t.ticket_id,
    pay.payment_id,
    pay.amount,
    bag.baggage_id,
    bag.weight_kg
FROM Ticket t
JOIN Booking b
    ON b.booking_id = t.booking_id
LEFT JOIN Payment pay
    ON pay.booking_id = b.booking_id
LEFT JOIN Baggage bag
    ON bag.ticket_id = t.ticket_id;

SELECT
    fs.schedule_id,
    f.flight_number,
    cm.name,
    sc.assigned_role
FROM Flight_Schedule fs
JOIN Flight f
    ON f.flight_id = fs.flight_id
JOIN Schedule_Crew sc
    ON sc.schedule_id = fs.schedule_id
JOIN Crew_Member cm
    ON cm.crew_id = sc.crew_id;


SELECT COUNT(*) AS total_airlines FROM Airline;
SELECT COUNT(*) AS total_airports FROM Airport;
SELECT COUNT(*) AS total_flights FROM Flight;
SELECT COUNT(*) AS total_aircraft FROM Aircraft;
SELECT COUNT(*) AS total_schedules FROM Flight_Schedule;
SELECT COUNT(*) AS total_seats FROM Seat;
SELECT COUNT(*) AS total_passengers FROM Passenger;
SELECT COUNT(*) AS total_bookings FROM Booking;
SELECT COUNT(*) AS total_tickets FROM Ticket;
SELECT COUNT(*) AS total_payments FROM Payment;
SELECT COUNT(*) AS total_crew_members FROM Crew_Member;
SELECT COUNT(*) AS total_baggage_records FROM Baggage;
SELECT COUNT(*) AS total_crew_assignments FROM Schedule_Crew;
