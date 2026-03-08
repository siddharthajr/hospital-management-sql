CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients(
    PatientID INT PRIMARY KEY,
    Name CHAR(50),
    Age INT,
    Gender CHAR(10)
);

INSERT INTO Patients VALUES
(1, 'Rahul', 25, 'Male'),
(2, 'Anita', 30, 'Female'),
(3, 'Vikram', 40, 'Male'),
(4, 'Priya', 28, 'Female'),
(5, 'Amit', 35, 'Male'),
(6, 'Sneha', 32, 'Female'),
(7, 'Rohan', 22, 'Male'),
(8, 'Kavya', 27, 'Female'),
(9, 'Siddharth', 31, 'Male'),
(10, 'Neha', 29, 'Female'),
(11, 'Arjun', 45, 'Male'),
(12, 'Meera', 38, 'Female'),
(13, 'Aditya', 33, 'Male'),
(14, 'Shreya', 26, 'Female'),
(15, 'Tarun', 41, 'Male');

SELECT * FROM Patients;

CREATE TABLE Doctors(
    DoctorID INT PRIMARY KEY,
    Name CHAR(50),
    Specialization CHAR(50)
);

INSERT INTO Doctors VALUES
(1, 'Dr Sharma', 'Cardiology'),
(2, 'Dr Kumar', 'Neurology'),
(3, 'Dr Iyer', 'Orthopedics'),
(4, 'Dr Reddy', 'Dermatology'),
(5, 'Dr Mehta', 'Pediatrics'),
(6, 'Dr Nair', 'ENT'),
(7, 'Dr Singh', 'Gynecology'),
(8, 'Dr Verma', 'Oncology'),
(9, 'Dr Gupta', 'Urology'),
(10, 'Dr Joshi', 'General Surgery');

SELECT * FROM Doctors

CREATE TABLE Appointments(
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

INSERT INTO Appointments VALUES
(1, 1, 1, '2026-03-10'),
(2, 2, 2, '2026-03-11'),
(3, 3, 3, '2026-03-12'),
(4, 4, 4, '2026-03-13'),
(5, 5, 5, '2026-03-14'),
(6, 6, 6, '2026-03-15'),
(7, 7, 7, '2026-03-16'),
(8, 8, 8, '2026-03-17'),
(9, 9, 9, '2026-03-18'),
(10, 10, 10, '2026-03-19');

SELECT * FROM Appointments

SELECT * 
FROM Patients
WHERE Age > 30;

SELECT *
FROM Doctors
WHERE Specialization = 'Cardiology';

SELECT 
P.Name AS Patient,
D.Name AS Doctor,
A.AppointmentDate
FROM Appointments A
JOIN Patients P ON A.PatientID = P.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID;

SELECT COUNT(*) AS TotalPatients
FROM Patients;

SELECT 
DoctorID,
COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY DoctorID;

SELECT DISTINCT DoctorID
FROM Appointments;

SELECT 
P.PatientID,
P.Name,
D.Name AS DoctorName,
D.Specialization
FROM Patients P
JOIN Appointments A ON P.PatientID = A.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID;

SELECT Name, COUNT(PatientID)
FROM Patients
GROUP BY Name;

SELECT 
P.PatientID,
P.Name,
A.AppointmentDate
FROM Patients P
INNER JOIN Appointments A
ON P.PatientID = A.PatientID;

SELECT 
D.Name AS Doctor,
A.AppointmentDate
FROM Doctors D
INNER JOIN Appointments A
ON D.DoctorID = A.DoctorID;

SELECT 
P.Name AS Patient,
D.Name AS Doctor,
D.Specialization,
A.AppointmentDate
FROM Appointments A
INNER JOIN Patients P
ON A.PatientID = P.PatientID
INNER JOIN Doctors D
ON A.DoctorID = D.DoctorID;

SELECT 
D.Name AS Doctor,
COUNT(A.AppointmentID) AS TotalAppointments
FROM Doctors D
INNER JOIN Appointments A
ON D.DoctorID = A.DoctorID
GROUP BY D.Name;

SELECT 
D.Name AS Doctor,
COUNT(A.AppointmentID) AS TotalAppointments
FROM Doctors D
INNER JOIN Appointments A
ON D.DoctorID = A.DoctorID
GROUP BY D.Name;

SELECT 
D.Name,
A.AppointmentDate
FROM Doctors D
LEFT JOIN Appointments A
ON D.DoctorID = A.DoctorID;

SELECT 
P.Name AS Patient,
D.Name AS Doctor,
A.AppointmentDate
FROM Patients P
LEFT JOIN Appointments A
ON P.PatientID = A.PatientID
LEFT JOIN Doctors D
ON A.DoctorID = D.DoctorID;

SELECT 
P.Name,
A.AppointmentDate
FROM Patients P
RIGHT JOIN Appointments A
ON P.PatientID = A.PatientID;

SELECT 
P.Name AS Patient,
D.Name AS Doctor,
A.AppointmentDate
FROM Patients P
RIGHT JOIN Appointments A
ON P.PatientID = A.PatientID
RIGHT JOIN Doctors D
ON A.DoctorID = D.DoctorID;

SELECT Name FROM Patients
UNION ALL
SELECT Name FROM Doctors;

SELECT 
P.Name,
D.Specialization
FROM Patients P
CROSS JOIN Doctors D;

SELECT 
P.Name AS Patient,
D.Name AS Doctor,
D.Specialization
FROM Patients P
CROSS JOIN Doctors D;

SELECT Name
FROM Doctors
WHERE DoctorID IN (
    SELECT DoctorID
    FROM Appointments
);

SELECT Name, Age
FROM Patients
WHERE Age = (
    SELECT MAX(Age)
    FROM Patients
);

SELECT Name
FROM Patients
WHERE PatientID IN (
    SELECT PatientID
    FROM Appointments
    WHERE AppointmentDate > '2026-03-14'
);

SELECT Name,
CASE
    WHEN Specialization = 'Cardiology' THEN 'Heart Specialist'
    WHEN Specialization = 'Neurology' THEN 'Brain Specialist'
    ELSE 'Other Specialist'
END AS Department
FROM Doctors;

SELECT Name, Age
FROM Patients
ORDER BY 
CASE
    WHEN Age < 30 THEN 1
    WHEN Age BETWEEN 30 AND 40 THEN 2
    ELSE 3
END;

SELECT Name, Age
FROM Patients
WHERE Age = (
    SELECT MAX(Age)
    FROM Patients
);