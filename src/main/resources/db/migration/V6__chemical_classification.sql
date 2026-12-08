ALTER TABLE public."Chemical"
    ADD COLUMN chemical_class VARCHAR(20) NOT NULL DEFAULT 'OTHER';

ALTER TABLE public."Chemical"
    ADD CONSTRAINT ck_chemical_class
        CHECK (chemical_class IN ('ELEMENT', 'ACID', 'BASE', 'OXIDE', 'SALT', 'OTHER'));
