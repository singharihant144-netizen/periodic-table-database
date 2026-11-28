-- Periodic Table Database
-- Rebuild with: psql -U postgres -f periodic_table.sql

DROP DATABASE IF EXISTS periodic_table;
CREATE DATABASE periodic_table WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';
ALTER DATABASE periodic_table OWNER TO freecodecamp;
\connect periodic_table

CREATE TABLE elements (
    atomic_number INTEGER NOT NULL,
    symbol VARCHAR(2) NOT NULL,
    name VARCHAR(40) NOT NULL,
    CONSTRAINT elements_pkey PRIMARY KEY (atomic_number),
    CONSTRAINT elements_symbol_key UNIQUE (symbol),
    CONSTRAINT elements_name_key UNIQUE (name)
);

CREATE TABLE types (
    type_id INTEGER NOT NULL,
    type VARCHAR(30) NOT NULL,
    CONSTRAINT types_pkey PRIMARY KEY (type_id)
);

CREATE TABLE properties (
    atomic_number INTEGER NOT NULL,
    atomic_mass NUMERIC NOT NULL,
    melting_point_celsius NUMERIC NOT NULL,
    boiling_point_celsius NUMERIC NOT NULL,
    type_id INTEGER NOT NULL,
    CONSTRAINT properties_pkey PRIMARY KEY (atomic_number),
    CONSTRAINT properties_atomic_number_fkey FOREIGN KEY (atomic_number) REFERENCES elements (atomic_number),
    CONSTRAINT properties_type_id_fkey FOREIGN KEY (type_id) REFERENCES types (type_id)
);

ALTER TABLE ONLY elements ADD CONSTRAINT elements_atomic_number_key UNIQUE (atomic_number);
ALTER TABLE ONLY properties ADD CONSTRAINT properties_atomic_number_key UNIQUE (atomic_number);

ALTER TABLE elements OWNER TO freecodecamp;
ALTER TABLE types OWNER TO freecodecamp;
ALTER TABLE properties OWNER TO freecodecamp;

INSERT INTO types (type_id, type) VALUES (1, 'metal'), (2, 'metalloid'), (3, 'nonmetal');

INSERT INTO elements (atomic_number, symbol, name) VALUES
(1, 'H', 'Hydrogen'),
(2, 'He', 'Helium'),
(3, 'Li', 'Lithium'),
(4, 'Be', 'Beryllium'),
(5, 'B', 'Boron'),
(6, 'C', 'Carbon'),
(7, 'N', 'Nitrogen'),
(8, 'O', 'Oxygen'),
(9, 'F', 'Fluorine'),
(10, 'Ne', 'Neon');

INSERT INTO properties (atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, type_id) VALUES
(1, 1.008, -259.1, -252.9, 3),
(2, 4.0026, -272.2, -269, 3),
(3, 6.94, 180.54, 1342, 1),
(4, 9.0122, 1287, 2470, 1),
(5, 10.81, 2075, 4000, 2),
(6, 12.011, 3550, 4027, 3),
(7, 14.007, -210.1, -195.8, 3),
(8, 15.999, -218, -183, 3),
(9, 18.998, -220, -188.1, 3),
(10, 20.18, -248.6, -246.1, 3);
