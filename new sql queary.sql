create database movies

use movies
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    duration INT,
    language VARCHAR(30),
    release_date DATE
);

CREATE TABLE theaters(
      theaters_id INT PRIMARY KEY,
       NAME VARCHAR(100),
      location varchar(100)
      );
      
CREATE TABLE Screens (
    screen_id INT PRIMARY KEY,
    theaters_id INT,
    screen_name VARCHAR(50),
    total_seats INT,
    FOREIGN KEY (theaters_id) REFERENCES Theaters(theaters_id)
);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    price DECIMAL(10,2),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    screen_id INT,
    seat_number VARCHAR(10),
    seat_type VARCHAR(20),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    show_id INT,
    seat_id INT,
    booking_date DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_method VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);


INSERT INTO Movies VALUES
(1,'Leo','Action',160,'Tamil','2023-10-19'),
(2,'Jailer','Action',150,'Tamil','2023-08-10'),
(3,'Avengers Endgame','Action',180,'English','2019-04-26'),
(4,'KGF 2','Action',170,'Kannada','2022-04-14'),
(5,'Master','Action',155,'Tamil','2021-01-13'),
(6,'Vikram','Action',165,'Tamil','2022-06-03'),
(7,'Pushpa','Action',175,'Telugu','2021-12-17'),
(8,'RRR','Action',182,'Telugu','2022-03-25'),
(9,'Doctor Strange','Fantasy',130,'English','2022-05-06'),
(10,'Spider-Man No Way Home','Action',148,'English','2021-12-17'),
(11,'Interstellar','Sci-Fi',169,'English','2014-11-07'),
(12,'Inception','Sci-Fi',148,'English','2010-07-16'),
(13,'Bahubali 2','Historical',170,'Telugu','2017-04-28'),
(14,'Sivaji','Drama',185,'Tamil','2007-06-15'),
(15,'Enthiran','Sci-Fi',177,'Tamil','2010-10-01'),
(16,'Kaithi','Action',145,'Tamil','2019-10-25'),
(17,'Don','Comedy',140,'Tamil','2022-05-13'),
(18,'Love Today','Romance',150,'Tamil','2022-11-04'),
(19,'96','Romance',158,'Tamil','2018-10-04'),
(20,'Thuppakki','Action',165,'Tamil','2012-11-13');

INSERT INTO Theaters VALUES
(1,'PVR Cinemas','Chennai'),
(2,'INOX','Chennai'),
(3,'AGS Cinemas','Chennai'),
(4,'Rohini Theatre','Chennai'),
(5,'Escape Cinemas','Chennai'),
(6,'SPI Palazzo','Chennai'),
(7,'Sathyam Cinemas','Chennai'),
(8,'Kamala Theatre','Chennai'),
(9,'Udhayam Theatre','Chennai'),
(10,'Vettri Theatre','Chennai');

INSERT INTO Screens VALUES
(1,1,'Screen 1',100),(2,1,'Screen 2',120),
(3,2,'Screen 1',90),(4,2,'Screen 2',110),
(5,3,'Screen 1',150),(6,3,'Screen 2',130),
(7,4,'Screen 1',80),(8,4,'Screen 2',70),
(9,5,'Screen 1',140),(10,5,'Screen 2',100),
(11,6,'Screen 1',120),(12,6,'Screen 2',90),
(13,7,'Screen 1',160),(14,7,'Screen 2',150),
(15,8,'Screen 1',100),(16,8,'Screen 2',90),
(17,9,'Screen 1',110),(18,9,'Screen 2',95),
(19,10,'Screen 1',105),(20,10,'Screen 2',85);

INSERT INTO Shows VALUES
(1,1,1,'2026-05-05 10:00:00',150),
(2,2,2,'2026-05-05 13:00:00',180),
(3,3,3,'2026-05-05 16:00:00',200),
(4,4,4,'2026-05-05 19:00:00',220),
(5,5,5,'2026-05-06 11:00:00',160),
(6,6,6,'2026-05-06 14:00:00',170),
(7,7,7,'2026-05-06 17:00:00',180),
(8,8,8,'2026-05-06 20:00:00',190),
(9,9,9,'2026-05-07 10:30:00',210),
(10,10,10,'2026-05-07 13:30:00',220),
(11,11,11,'2026-05-07 16:30:00',200),
(12,12,12,'2026-05-07 19:30:00',210),
(13,13,13,'2026-05-08 10:00:00',230),
(14,14,14,'2026-05-08 13:00:00',180),
(15,15,15,'2026-05-08 16:00:00',200),
(16,16,16,'2026-05-08 19:00:00',170),
(17,17,17,'2026-05-09 11:00:00',160),
(18,18,18,'2026-05-09 14:00:00',150),
(19,19,19,'2026-05-09 17:00:00',140),
(20,20,20,'2026-05-09 20:00:00',180),
(21,1,2,'2026-05-10 10:00:00',150),
(22,2,3,'2026-05-10 13:00:00',180),
(23,3,4,'2026-05-10 16:00:00',200),
(24,4,5,'2026-05-10 19:00:00',220),
(25,5,6,'2026-05-10 22:00:00',160);

INSERT INTO Seats VALUES
(1,1,'A1','Gold'),(2,1,'A2','Gold'),(3,1,'A3','Silver'),
(4,2,'A1','Gold'),(5,2,'A2','Silver'),(6,2,'A3','Silver'),
(7,3,'B1','Gold'),(8,3,'B2','Gold'),(9,3,'B3','Silver'),
(10,4,'C1','Gold'),(11,4,'C2','Silver'),(12,4,'C3','Silver'),
(13,5,'D1','Platinum'),(14,5,'D2','Gold'),(15,5,'D3','Silver'),
(16,6,'E1','Gold'),(17,6,'E2','Silver'),(18,6,'E3','Silver'),
(19,7,'F1','Gold'),(20,7,'F2','Gold'),(21,7,'F3','Silver'),
(22,8,'G1','Gold'),(23,8,'G2','Silver'),(24,8,'G3','Silver'),
(25,9,'H1','Gold'),(26,9,'H2','Silver'),(27,9,'H3','Silver'),
(28,10,'I1','Gold'),(29,10,'I2','Silver'),(30,10,'I3','Silver');


INSERT INTO Bookings VALUES
(1,'Durga',1,1,'2026-05-01','Confirmed'),
(2,'Ravi',2,4,'2026-05-01','Confirmed'),
(3,'Kumar',3,7,'2026-05-02','Cancelled'),
(4,'Anu',4,10,'2026-05-02','Confirmed'),
(5,'Priya',5,13,'2026-05-03','Pending'),
(6,'Arun',6,16,'2026-05-03','Confirmed'),
(7,'Meena',7,19,'2026-05-03','Confirmed'),
(8,'Karthik',8,22,'2026-05-04','Confirmed'),
(9,'Divya',9,25,'2026-05-04','Cancelled'),
(10,'Siva',10,28,'2026-05-04','Confirmed'),
(11,'Ramesh',11,2,'2026-05-05','Confirmed'),
(12,'Vijay',12,5,'2026-05-05','Confirmed'),
(13,'Ajith',13,8,'2026-05-05','Confirmed'),
(14,'Surya',14,11,'2026-05-05','Pending'),
(15,'Nisha',15,14,'2026-05-06','Confirmed'),
(16,'Keerthi',16,17,'2026-05-06','Confirmed'),
(17,'Rahul',17,20,'2026-05-06','Cancelled'),
(18,'Sneha',18,23,'2026-05-06','Confirmed'),
(19,'Deepak',19,26,'2026-05-07','Confirmed'),
(20,'Harish',20,29,'2026-05-07','Confirmed'),
(21,'Gopi',21,3,'2026-05-07','Pending'),
(22,'Mani',22,6,'2026-05-07','Confirmed'),
(23,'Bala',23,9,'2026-05-08','Confirmed'),
(24,'Raja',24,12,'2026-05-08','Confirmed'),
(25,'Senthil',25,15,'2026-05-08','Confirmed');
      
      
      INSERT INTO Payments VALUES
(1,1,150,'Success','UPI'),
(2,2,180,'Success','Card'),
(3,3,200,'Failed','UPI'),
(4,4,220,'Success','NetBanking'),
(5,5,160,'Pending','UPI'),
(6,6,170,'Success','Card'),
(7,7,180,'Success','UPI'),
(8,8,190,'Success','Card'),
(9,9,210,'Failed','UPI'),
(10,10,220,'Success','NetBanking'),
(11,11,150,'Success','UPI'),
(12,12,180,'Success','Card'),
(13,13,230,'Success','UPI'),
(14,14,180,'Pending','Card'),
(15,15,200,'Success','UPI'),
(16,16,170,'Success','Card'),
(17,17,160,'Failed','UPI'),
(18,18,150,'Success','UPI'),
(19,19,140,'Success','Card'),
(20,20,180,'Success','UPI'),
(21,21,150,'Pending','UPI'),
(22,22,180,'Success','Card'),
(23,23,200,'Success','UPI'),
(24,24,220,'Success','NetBanking'),
(25,25,160,'Success','UPI');

select * from seats
where 'seat_id' = 'available';



alter table bookings(
      booking_id int primary key,
      seat_id int not null,
      show_id int not null,
      unique (show_id,seat_id)
      );
select*from bookings 
INSERT INTO bookings (booking_id, seat_id, show_id)
use movies
		
        select * from shows
        
 alter table bookings       
 select * from bookings
 
  insert into bookings
  values(5,"kavi",1,1, '2026-05-05 09:00:00', 'confirmed');
  
  select * from movies
  SELECT movie_id,title,
    SUM(price) AS total_revenue
FROM movies 
JOIN shows  ON s.movie_id = m.movie_id
JOIN tickets ON t.show_id = s.show_id
GROUP BY m.movie_id, m.title
ORDER BY total_revenue DESC;
   