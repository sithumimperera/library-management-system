Create Table Account (
	AccountID int Primary Key,
	Username varchar(50) not null,
	Password varchar(50) not null,
	Email varchar(100),
	ContactNo varchar(15)
	);

Create Table Member (
	RegistrationNo int Primary Key,
	AccountID int,
	MembershipDate date,
	Foreign Key (AccountID) references Account(AccountID)
	);

Create Table Librarian (
	EmployeeNo int Primary Key,
	AccountID int,
	DateHired date,
	Foreign Key (AccountID) references Account(AccountID)
	);

Create Table Publisher (
	PublisherID int Primary Key,
	Name varchar(100),
	YearofPublication int
	);

Create Table Book (
	ISBN varchar(20) Primary Key,
	PublisherID int,
	Title varchar(150),
	Author varchar(100),
	Genre varchar(50),
	Foreign Key (PublisherID) references Publisher(PublisherID)
	);

Create Table BookCopy (
	CopyID int Primary Key, 
	ISBN varchar(20),
	Status varchar(20) check (Status IN ('Available', 'Borrowed', 'Reserved')),
	Foreign Key (ISBN) references Book(ISBN)
	);


Create Table Borrow (
	BorrowedDate date Primary Key,
	RegistrationNo int,
	CopyID int,
	EmployeeNo int,
	DueDate date,
	ReturnDate date,
	Foreign Key (RegistrationNo) references Member(RegistrationNo),
	Foreign Key (CopyID) references BookCopy(CopyID),
	Foreign Key (EmployeeNo) references Librarian(EmployeeNo)
	);

Create Table Reserve (
	ReservedDate date Primary Key,
	RegistrationNo int,
	CopyID int,
	EmployeeNo int,
	Status varchar(20) check (Status in ('Pending', 'Collected', 'Cancelled')),
	Foreign Key (RegistrationNo) references Member(RegistrationNo),
	Foreign Key (CopyID) references BookCopy(CopyID),
	Foreign Key (EmployeeNo) references Librarian(EmployeeNo)
	);


Create Table Catalogues (
	ISBN varchar(20),
	EmployeeNo int,
	Primary Key (ISBN, EmployeeNo),
	Foreign Key (ISBN) references Book(ISBN),
	Foreign Key (EmployeeNo) references Librarian(EmployeeNo)
	);

Create Table Maintains (
	CopyID int,
	EmployeeNo int,
	Primary Key (CopyID, EmployeeNo),
	Foreign Key (CopyID) references BookCopy(CopyID),
	Foreign Key (EmployeeNo) references Librarian(EmployeeNo)
	);



	insert into Account Values
	(1001, 'kai_azer', 'pass123', 'malakaiazer@gmail.com', 0711234567),
	(1002, 'pae_gray', 'pass456', 'paedyngray@gmail.com', 0705736149),
	(1003, 'aaron_warner', 'pass789', 'warneranderson@library.com', 0701278546),
	(1004, 'juliette_ferrars', 'pass101', 'julietteferrars@library.com', 0773641257),
	(1005, 'kenji_kishimoto', 'pass523', 'kishimoto@gmail.com', 0702153674),
	(1006, 'jacks_hollow', 'pass753', 'princeofhearts@gmail.com', 0775214975),
	(1007, 'eva_fox', 'pass549', 'evangelinefox@library.com', 0771698752),
	(1008, 'cardan_greenbriar', 'pass341', 'greenbriar@gmail.com', 0714573129),
	(1009, 'jude_duarte', 'pass342', 'judeduarte@gmail.com', 0713654278);

	select * from Account

	insert into Member Values
	(1, 1001, '2022-04-08'),
	(2, 1002, '2022-04-07'),
	(3, 1005, '2020-03-05'),
	(4, 1006, '2023-08-15'),
	(5, 1008, '2024-05-17'),
	(6, 1009, '2025-03-11');

	select * from Book


	insert into Librarian Values
	(7, 1003, '2022-07-24'),
	(8, 1004, '2022-07-23'),
	(9, 1007, '2021-02-14');

	insert into Publisher Values
	(3001, 'Penguin Random House', 2020),
	(3002, 'Harper Collins', 2014),
	(3003, 'Disney Hyperion', 2023),
	(3004, 'Henry Holt & Company', 2020),
	(3005, 'Simon & Schuster', 2023),
	(3006, 'Bloomsbury Publishing', 1997),
	(3007, 'Peter Pauper Press', 1813);

	insert into Book Values
	('9780060935467', 3002, 'To Kill a Mockingbird', 'Harper Lee', 'Classics'),
	('9780142437209', 3001, 'Jane Eye', 'Charlotte Bronte', 'Classics'),
	('9781441341709', 3007, 'Pride and Prejudice', 'Jane Austen', 'Romance'),
	('9780439554930', 3006, 'Harry Potter and the Philosopher Stone', 'J.K. Rowlling', 'Fantasy'),
	('9781368098168 ', 3003, 'Percy Jackson and the Lightning Thief', 'Rick Riordan', 'Mythology'),
	('9780062085481', 3002, 'Shatter Me', 'Tahereh Mafi', 'Dystopia'),
	('9788419688361', 3005, 'Powerless', 'Lauren Roberts', 'Dystopia'),
	('9781368052405', 3001, 'The Inheritance Games', 'Jennifer Barnes', 'Mystery'),
	('9781627792127', 3004, 'Six of Crows', 'Leigh Bardugo', 'Fantasy'),
	('9780062315007', 3002, 'The Alchemist', 'Paulo Coelho', 'Philosophy');


