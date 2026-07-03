
mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| banking_system     |
| college            |
| hotel_db           |
| information_schema |
| mydatabase         |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
8 rows in set (0.13 sec)

mysql> create database Movies;
Query OK, 1 row affected (0.07 sec)

mysql> drop database Movies;
Query OK, 0 rows affected (0.10 sec)

mysql> -- Create Database
mysql> CREATE DATABASE MovieDB;
Query OK, 1 row affected (0.01 sec)

mysql>
mysql> USE MovieDB;
Database changed
mysql>
mysql> -- Create Movie Table
mysql> CREATE TABLE Movies (
    ->     movie_id INT PRIMARY KEY,
    ->     title VARCHAR(100) NOT NULL,
    ->     genre VARCHAR(50),
    ->     release_year INT,
    ->     duration INT,
    ->     language VARCHAR(30),
    ->     rating DECIMAL(2,1)
    -> );
Query OK, 0 rows affected (0.10 sec)

mysql> show table Movies;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'Movies' at line 1
mysql> INSERT INTO Movies VALUES
    -> (101, '3 Idiots', 'Comedy', 2009, 170, 'Hindi', 8.4),
    -> (102, 'Dangal', 'Sports', 2016, 161, 'Hindi', 8.3),
    -> (103, 'KGF Chapter 1', 'Action', 2018, 156, 'Kannada', 8.2),
    -> (104, 'Pushpa', 'Action', 2021, 179, 'Telugu', 7.6),
    -> (105, 'RRR', 'Action', 2022, 182, 'Telugu', 8.0),
    -> (106, 'Bahubali', 'Fantasy', 2015, 159, 'Telugu', 8.0),
    -> (107, 'Drishyam', 'Thriller', 2015, 163, 'Hindi', 8.2),
    -> (108, 'Jawan', 'Action', 2023, 169, 'Hindi', 7.5),
    -> (109, 'Animal', 'Action', 2023, 201, 'Hindi', 6.9),
    -> (110, 'Chhichhore', 'Comedy', 2019, 143, 'Hindi', 8.3);
Query OK, 10 rows affected (0.03 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select * from Movies;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      104 | Pushpa        | Action   |         2021 |      179 | Telugu   |    7.6 |
|      105 | RRR           | Action   |         2022 |      182 | Telugu   |    8.0 |
|      106 | Bahubali      | Fantasy  |         2015 |      159 | Telugu   |    8.0 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      108 | Jawan         | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action   |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+----------+--------------+----------+----------+--------+
10 rows in set (0.01 sec)

mysql> select title,genre from Movies;
+---------------+----------+
| title         | genre    |
+---------------+----------+
| 3 Idiots      | Comedy   |
| Dangal        | Sports   |
| KGF Chapter 1 | Action   |
| Pushpa        | Action   |
| RRR           | Action   |
| Bahubali      | Fantasy  |
| Drishyam      | Thriller |
| Jawan         | Action   |
| Animal        | Action   |
| Chhichhore    | Comedy   |
+---------------+----------+
10 rows in set (0.00 sec)

mysql> select * from movies;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      104 | Pushpa        | Action   |         2021 |      179 | Telugu   |    7.6 |
|      105 | RRR           | Action   |         2022 |      182 | Telugu   |    8.0 |
|      106 | Bahubali      | Fantasy  |         2015 |      159 | Telugu   |    8.0 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      108 | Jawan         | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action   |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+----------+--------------+----------+----------+--------+
10 rows in set (0.00 sec)

mysql> select * from movies where release_year = 2016;
+----------+--------+--------+--------------+----------+----------+--------+
| movie_id | title  | genre  | release_year | duration | language | rating |
+----------+--------+--------+--------------+----------+----------+--------+
|      102 | Dangal | Sports |         2016 |      161 | Hindi    |    8.3 |
+----------+--------+--------+--------------+----------+----------+--------+
1 row in set (0.01 sec)

mysql> select * from movies where release_year >2016;
+----------+---------------+--------+--------------+----------+----------+--------+
| movie_id | title         | genre  | release_year | duration | language | rating |
+----------+---------------+--------+--------------+----------+----------+--------+
|      103 | KGF Chapter 1 | Action |         2018 |      156 | Kannada  |    8.2 |
|      104 | Pushpa        | Action |         2021 |      179 | Telugu   |    7.6 |
|      105 | RRR           | Action |         2022 |      182 | Telugu   |    8.0 |
|      108 | Jawan         | Action |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore    | Comedy |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+--------+--------------+----------+----------+--------+
6 rows in set (0.00 sec)

mysql> select * from movies where language = "hindi";
+----------+------------+----------+--------------+----------+----------+--------+
| movie_id | title      | genre    | release_year | duration | language | rating |
+----------+------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots   | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal     | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      107 | Drishyam   | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      108 | Jawan      | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal     | Action   |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+------------+----------+--------------+----------+----------+--------+
6 rows in set (0.01 sec)

mysql> select * from movies where rating >8;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+----------+--------------+----------+----------+--------+
5 rows in set (0.00 sec)

mysql> select * from movies where order by ratings desc;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'order by ratings desc' at line 1
mysql> SELECT * FROM Movies
    -> ORDER BY rating DESC;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      105 | RRR           | Action   |         2022 |      182 | Telugu   |    8.0 |
|      106 | Bahubali      | Fantasy  |         2015 |      159 | Telugu   |    8.0 |
|      104 | Pushpa        | Action   |         2021 |      179 | Telugu   |    7.6 |
|      108 | Jawan         | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action   |         2023 |      201 | Hindi    |    6.9 |
+----------+---------------+----------+--------------+----------+----------+--------+
10 rows in set (0.01 sec)

mysql> select count(*) as total_movies from movies;
+--------------+
| total_movies |
+--------------+
|           10 |
+--------------+
1 row in set (0.04 sec)

mysql> SELECT * FROM Movies
    -> ORDER BY duration DESC
    -> limit 1;
+----------+--------+--------+--------------+----------+----------+--------+
| movie_id | title  | genre  | release_year | duration | language | rating |
+----------+--------+--------+--------------+----------+----------+--------+
|      109 | Animal | Action |         2023 |      201 | Hindi    |    6.9 |
+----------+--------+--------+--------------+----------+----------+--------+
1 row in set (0.00 sec)

mysql> CREATE TABLE Actors (
    ->     actor_id INT PRIMARY KEY,
    ->     actor_name VARCHAR(100),
    ->     gender VARCHAR(10),
    ->     age INT,
    ->     nationality VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> CREATE TABLE Directors (
    ->     director_id INT PRIMARY KEY,
    ->     director_name VARCHAR(100),
    ->     nationality VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> CREATE TABLE Movie_Director (
    ->     movie_id INT,
    ->     director_id INT,
    ->     PRIMARY KEY (movie_id, director_id),
    ->     FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    ->     FOREIGN KEY (director_id) REFERENCES Directors(director_id)
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> CREATE TABLE Movie_Actor (
    ->     movie_id INT,
    ->     actor_id INT,
    ->     PRIMARY KEY (movie_id, actor_id),
    ->     FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    ->     FOREIGN KEY (actor_id) REFERENCES Actors(actor_id)
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> CREATE TABLE Users (
    ->     user_id INT PRIMARY KEY,
    ->     user_name VARCHAR(100),
    ->     email VARCHAR(100)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> CREATE TABLE Reviews (
    ->     review_id INT PRIMARY KEY,
    ->     movie_id INT,
    ->     user_id INT,
    ->     rating DECIMAL(2,1),
    ->     review TEXT,
    ->     FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    ->     FOREIGN KEY (user_id) REFERENCES Users(user_id)
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> SELECT m.title, a.actor_name
    -> FROM Movies m
    -> JOIN Movie_Actor ma
    -> ON m.movie_id = ma.movie_id
    -> JOIN Actors a
    -> ON ma.actor_id = a.actor_id;
Empty set (0.02 sec)

mysql> UPDATE Movies
    -> SET rating = 8.8
    -> WHERE movie_id = 1;
Query OK, 0 rows affected (0.01 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> SELECT AVG(rating) AS average_rating
    -> FROM Movies;
+----------------+
| average_rating |
+----------------+
|        7.94000 |
+----------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM Movies;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      104 | Pushpa        | Action   |         2021 |      179 | Telugu   |    7.6 |
|      105 | RRR           | Action   |         2022 |      182 | Telugu   |    8.0 |
|      106 | Bahubali      | Fantasy  |         2015 |      159 | Telugu   |    8.0 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      108 | Jawan         | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action   |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+----------+--------------+----------+----------+--------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM Actors;
Empty set (0.00 sec)

mysql> SELECT * FROM Directors;
Empty set (0.00 sec)

mysql> SELECT * FROM Reviews;
Empty set (0.01 sec)

mysql> SELECT * FROM Directors;
Empty set (0.00 sec)

mysql> INSERT INTO Actors (actor_id, actor_name, gender, age, nationality)
    -> VALUES
    -> (1, 'Shah Rukh Khan', 'Male', 60, 'Indian'),
    -> (2, 'Aamir Khan', 'Male', 61, 'Indian'),
    -> (3, 'Salman Khan', 'Male', 60, 'Indian'),
    -> (4, 'Ranbir Kapoor', 'Male', 44, 'Indian'),
    -> (5, 'Allu Arjun', 'Male', 44, 'Indian'),
    -> (6, 'Yash', 'Male', 40, 'Indian'),
    -> (7, 'Prabhas', 'Male', 47, 'Indian'),
    -> (8, 'Ram Charan', 'Male', 41, 'Indian'),
    -> (9, 'Deepika Padukone', 'Female', 40, 'Indian'),
    -> (10, 'Alia Bhatt', 'Female', 33, 'Indian'),
    -> (11, 'Kareena Kapoor', 'Female', 46, 'Indian'),
    -> (12, 'Kiara Advani', 'Female', 35, 'Indian'),
    -> (13, 'Rashmika Mandanna', 'Female', 31, 'Indian'),
    -> (14, 'Kriti Sanon', 'Female', 36, 'Indian'),
    -> (15, 'Vicky Kaushal', 'Male', 38, 'Indian');
Query OK, 15 rows affected (0.01 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> select * from actors;
+----------+-------------------+--------+------+-------------+
| actor_id | actor_name        | gender | age  | nationality |
+----------+-------------------+--------+------+-------------+
|        1 | Shah Rukh Khan    | Male   |   60 | Indian      |
|        2 | Aamir Khan        | Male   |   61 | Indian      |
|        3 | Salman Khan       | Male   |   60 | Indian      |
|        4 | Ranbir Kapoor     | Male   |   44 | Indian      |
|        5 | Allu Arjun        | Male   |   44 | Indian      |
|        6 | Yash              | Male   |   40 | Indian      |
|        7 | Prabhas           | Male   |   47 | Indian      |
|        8 | Ram Charan        | Male   |   41 | Indian      |
|        9 | Deepika Padukone  | Female |   40 | Indian      |
|       10 | Alia Bhatt        | Female |   33 | Indian      |
|       11 | Kareena Kapoor    | Female |   46 | Indian      |
|       12 | Kiara Advani      | Female |   35 | Indian      |
|       13 | Rashmika Mandanna | Female |   31 | Indian      |
|       14 | Kriti Sanon       | Female |   36 | Indian      |
|       15 | Vicky Kaushal     | Male   |   38 | Indian      |
+----------+-------------------+--------+------+-------------+
15 rows in set (0.00 sec)

mysql> UPDATE Actors
    -> SET age = 41
    -> WHERE actor_id = 6;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> select * from actors;
+----------+-------------------+--------+------+-------------+
| actor_id | actor_name        | gender | age  | nationality |
+----------+-------------------+--------+------+-------------+
|        1 | Shah Rukh Khan    | Male   |   60 | Indian      |
|        2 | Aamir Khan        | Male   |   61 | Indian      |
|        3 | Salman Khan       | Male   |   60 | Indian      |
|        4 | Ranbir Kapoor     | Male   |   44 | Indian      |
|        5 | Allu Arjun        | Male   |   44 | Indian      |
|        6 | Yash              | Male   |   41 | Indian      |
|        7 | Prabhas           | Male   |   47 | Indian      |
|        8 | Ram Charan        | Male   |   41 | Indian      |
|        9 | Deepika Padukone  | Female |   40 | Indian      |
|       10 | Alia Bhatt        | Female |   33 | Indian      |
|       11 | Kareena Kapoor    | Female |   46 | Indian      |
|       12 | Kiara Advani      | Female |   35 | Indian      |
|       13 | Rashmika Mandanna | Female |   31 | Indian      |
|       14 | Kriti Sanon       | Female |   36 | Indian      |
|       15 | Vicky Kaushal     | Male   |   38 | Indian      |
+----------+-------------------+--------+------+-------------+
15 rows in set (0.00 sec)

mysql> INSERT INTO Directors (director_id, director_name, nationality)
    -> VALUES
    -> (1, 'Rajkumar Hirani', 'Indian'),
    -> (2, 'S. S. Rajamouli', 'Indian'),
    -> (3, 'Prashanth Neel', 'Indian'),
    -> (4, 'Atlee', 'Indian'),
    -> (5, 'Sukumar', 'Indian'),
    -> (6, 'Sandeep Reddy Vanga', 'Indian'),
    -> (7, 'Nitesh Tiwari', 'Indian'),
    -> (8, 'Abhishek Pathak', 'Indian'),
    -> (9, 'Karan Johar', 'Indian'),
    -> (10, 'Kabir Khan', 'Indian');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select * from directors;
+-------------+---------------------+-------------+
| director_id | director_name       | nationality |
+-------------+---------------------+-------------+
|           1 | Rajkumar Hirani     | Indian      |
|           2 | S. S. Rajamouli     | Indian      |
|           3 | Prashanth Neel      | Indian      |
|           4 | Atlee               | Indian      |
|           5 | Sukumar             | Indian      |
|           6 | Sandeep Reddy Vanga | Indian      |
|           7 | Nitesh Tiwari       | Indian      |
|           8 | Abhishek Pathak     | Indian      |
|           9 | Karan Johar         | Indian      |
|          10 | Kabir Khan          | Indian      |
+-------------+---------------------+-------------+
10 rows in set (0.00 sec)

mysql> SELECT m.title, d.director_name
    -> FROM Movies m
    -> JOIN Movie_Director md
    -> ON m.movie_id = md.movie_id
    -> JOIN Directors d
    -> ON md.director_id = d.director_id;
Empty set (0.01 sec)

mysql> show tables;
+-------------------+
| Tables_in_moviedb |
+-------------------+
| actors            |
| directors         |
| movie_actor       |
| movie_director    |
| movies            |
| reviews           |
| users             |
+-------------------+
7 rows in set (0.06 sec)

mysql> SELECT * FROM Movies;
+----------+---------------+----------+--------------+----------+----------+--------+
| movie_id | title         | genre    | release_year | duration | language | rating |
+----------+---------------+----------+--------------+----------+----------+--------+
|      101 | 3 Idiots      | Comedy   |         2009 |      170 | Hindi    |    8.4 |
|      102 | Dangal        | Sports   |         2016 |      161 | Hindi    |    8.3 |
|      103 | KGF Chapter 1 | Action   |         2018 |      156 | Kannada  |    8.2 |
|      104 | Pushpa        | Action   |         2021 |      179 | Telugu   |    7.6 |
|      105 | RRR           | Action   |         2022 |      182 | Telugu   |    8.0 |
|      106 | Bahubali      | Fantasy  |         2015 |      159 | Telugu   |    8.0 |
|      107 | Drishyam      | Thriller |         2015 |      163 | Hindi    |    8.2 |
|      108 | Jawan         | Action   |         2023 |      169 | Hindi    |    7.5 |
|      109 | Animal        | Action   |         2023 |      201 | Hindi    |    6.9 |
|      110 | Chhichhore    | Comedy   |         2019 |      143 | Hindi    |    8.3 |
+----------+---------------+----------+--------------+----------+----------+--------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM Actors;
+----------+-------------------+--------+------+-------------+
| actor_id | actor_name        | gender | age  | nationality |
+----------+-------------------+--------+------+-------------+
|        1 | Shah Rukh Khan    | Male   |   60 | Indian      |
|        2 | Aamir Khan        | Male   |   61 | Indian      |
|        3 | Salman Khan       | Male   |   60 | Indian      |
|        4 | Ranbir Kapoor     | Male   |   44 | Indian      |
|        5 | Allu Arjun        | Male   |   44 | Indian      |
|        6 | Yash              | Male   |   41 | Indian      |
|        7 | Prabhas           | Male   |   47 | Indian      |
|        8 | Ram Charan        | Male   |   41 | Indian      |
|        9 | Deepika Padukone  | Female |   40 | Indian      |
|       10 | Alia Bhatt        | Female |   33 | Indian      |
|       11 | Kareena Kapoor    | Female |   46 | Indian      |
|       12 | Kiara Advani      | Female |   35 | Indian      |
|       13 | Rashmika Mandanna | Female |   31 | Indian      |
|       14 | Kriti Sanon       | Female |   36 | Indian      |
|       15 | Vicky Kaushal     | Male   |   38 | Indian      |
+----------+-------------------+--------+------+-------------+
15 rows in set (0.00 sec)

mysql> SELECT * FROM Movie_Actor;
Empty set (0.00 sec)

mysql> INSERT INTO Movie_Actor (movie_id, actor_id)
    -> VALUES
    -> (101, 1),   -- 3 Idiots - Shah Rukh Khan (sample mapping)
    -> (102, 2),   -- Dangal - Aamir Khan
    -> (103, 6),   -- KGF - Yash
    -> (104, 5),   -- Pushpa - Allu Arjun
    -> (105, 8),   -- RRR - Ram Charan
    -> (106, 7),   -- Bahubali - Prabhas
    -> (107, 2),   -- Drishyam - Aamir Khan (sample)
    -> (108, 1),   -- Jawan - Shah Rukh Khan
    -> (109, 4),   -- Animal - Ranbir Kapoor
    -> (110, 15),  -- Chhichhore - Vicky Kaushal
    -> (108, 9),   -- Jawan - Deepika Padukone
    -> (109, 10),  -- Animal - Alia Bhatt
    -> (104, 13),  -- Pushpa - Rashmika Mandanna
    -> (110, 14),  -- Chhichhore - Kriti Sanon
    -> (103, 12);  -- KGF - Kiara Advani
Query OK, 15 rows affected (0.01 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Movie_Actor;
+----------+----------+
| movie_id | actor_id |
+----------+----------+
|      101 |        1 |
|      108 |        1 |
|      102 |        2 |
|      107 |        2 |
|      109 |        4 |
|      104 |        5 |
|      103 |        6 |
|      106 |        7 |
|      105 |        8 |
|      108 |        9 |
|      109 |       10 |
|      103 |       12 |
|      104 |       13 |
|      110 |       14 |
|      110 |       15 |
+----------+----------+
15 rows in set (0.00 sec)

mysql> SELECT m.title, a.actor_name
    -> FROM Movies m
    -> JOIN Movie_Actor ma
    -> ON m.movie_id = ma.movie_id
    -> JOIN Actors a
    -> ON ma.actor_id = a.actor_id;
+---------------+-------------------+
| title         | actor_name        |
+---------------+-------------------+
| 3 Idiots      | Shah Rukh Khan    |
| Dangal        | Aamir Khan        |
| KGF Chapter 1 | Yash              |
| KGF Chapter 1 | Kiara Advani      |
| Pushpa        | Allu Arjun        |
| Pushpa        | Rashmika Mandanna |
| RRR           | Ram Charan        |
| Bahubali      | Prabhas           |
| Drishyam      | Aamir Khan        |
| Jawan         | Shah Rukh Khan    |
| Jawan         | Deepika Padukone  |
| Animal        | Ranbir Kapoor     |
| Animal        | Alia Bhatt        |
| Chhichhore    | Kriti Sanon       |
| Chhichhore    | Vicky Kaushal     |
+---------------+-------------------+
15 rows in set (0.01 sec)

mysql>