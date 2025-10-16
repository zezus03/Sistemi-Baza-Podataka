INSERT INTO Lokacija (Adresa, RadnoVreme) VALUES ('Episkopska 64, Nis', '08:00 - 20:00');
INSERT INTO Lokacija (Adresa, RadnoVreme) VALUES ('Kosovska 14, Smederevo', '08:00 - 20:00');
INSERT INTO Lokacija (Adresa, RadnoVreme) VALUES ('Rasina Bara 16, Babusnica', '08:00 - 20:00');

INSERT INTO Odeljenje (Naziv, BrojeviProstorija, RadnoVreme) VALUES ('Radiologija', '101, 102', '08:00 - 20:00');
INSERT INTO Odeljenje (Naziv, BrojeviProstorija, RadnoVreme) VALUES ('Laboratorija', '203, 204', '08:00 - 20:00');
INSERT INTO Odeljenje (Naziv, BrojeviProstorija, RadnoVreme) VALUES ('Ginekologija', '111, 112', '08:00 - 20:00');
INSERT INTO Odeljenje (Naziv, BrojeviProstorija, RadnoVreme) VALUES ('Interna medicina', '220, 222', '08:00 - 20:00');
INSERT INTO Odeljenje (Naziv, BrojeviProstorija, RadnoVreme) VALUES ('Administracija', 'Prizemlje', '08:00 - 16:00');

INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (1, 1);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (1, 2);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (1, 3);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (1, 4);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (1, 5);

INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (2, 3);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (2, 4);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (2, 5);

INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (3, 1);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (3, 4);
INSERT INTO Lokacija_Odeljenje (LokacijaID, OdeljenjeID) VALUES (3, 5);

INSERT INTO Zaposleni (JMBG, Ime, Prezime, DatumRodjenja, Adresa, KontaktTelefon, Email, DatumZaposlenja, TipZaposlenog) 
VALUES ('2908003760013', 'Andrija', 'Stefanovic', TO_DATE('2003-08-29', 'YYYY-MM-DD'), 'Milosa Obilica 23', '0621888753', 'andrija.s@klinika.rs', TO_DATE('2019-09-16', 'YYYY-MM-DD'), 'Lekar');
INSERT INTO Zaposleni (JMBG, Ime, Prezime, DatumRodjenja, Adresa, KontaktTelefon, Email, DatumZaposlenja, TipZaposlenog) 
VALUES ('2811003780512', 'Djordje', 'Jovanovic', TO_DATE('2003-11-28', 'YYYY-MM-DD'), 'Slobodana Penezica Krcuna 5', '0644254828', 'djordje.j@poliklinika.rs', TO_DATE('2023-05-16', 'YYYY-MM-DD'), 'Lekar');
INSERT INTO Zaposleni (JMBG, Ime, Prezime, DatumRodjenja, Adresa, KontaktTelefon, Email, DatumZaposlenja, TipZaposlenog) 
VALUES ('2311003760011', 'Luka', 'Nikolic', TO_DATE('2003-09-23', 'YYYY-MM-DD'), 'Panonska 13', '0644171773', 'luka.n@klinika.rs', TO_DATE('2020-05-16', 'YYYY-MM-DD'), 'Administracija');
INSERT INTO Zaposleni (JMBG, Ime, Prezime, DatumRodjenja, Adresa, KontaktTelefon, Email, DatumZaposlenja, TipZaposlenog) 
VALUES ('2911007750512', 'Djurdjina', 'Jovanovic', TO_DATE('2005-11-29', 'YYYY-MM-DD'), 'Draginac 13', '0612345678', 'djurdjina.j@klinika.rs', TO_DATE('2020-05-16', 'YYYY-MM-DD'), 'MedicinskaSestra');
INSERT INTO Zaposleni (JMBG, Ime, Prezime, DatumRodjenja, Adresa, KontaktTelefon, Email, DatumZaposlenja, TipZaposlenog) 
VALUES ('2410000640013', 'Anastasija', 'Raznatovic', TO_DATE('2000-10-24', 'YYYY-MM-DD'), 'Bobana Rajovica 13', '0621888863', 'anastasija.r@klinika.rs', TO_DATE('2020-05-16', 'YYYY-MM-DD'), 'Laborant');

INSERT INTO Lekar (JMBG, Specijalizacija, BrojLicence) VALUES ('2908003760013', 'Ginekolog', 'L12345');
INSERT INTO Lekar (JMBG, Specijalizacija, BrojLicence) VALUES ('2811003780512', 'Kardiolog', 'L67890');
INSERT INTO MedicinskaSestra (JMBG) VALUES ('2911007750512');
INSERT INTO Laborant (JMBG) VALUES ('2410000640013');
INSERT INTO AdministrativnoOsoblje (JMBG) VALUES ('2311003760011');

UPDATE Odeljenje SET OdgovorniLekarJMBG = '2908003760013' WHERE OdeljenjeID = 3;
UPDATE Odeljenje SET OdgovorniLekarJMBG = '2811003780512' WHERE OdeljenjeID = 4;

INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2908003760013', 3);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2811003780512', 4);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2911007750512', 4);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2911007750512', 3);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2410000640013', 2);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2410000640013', 1);
INSERT INTO Radi_U (ZaposleniJMBG, OdeljenjeID) VALUES ('2311003760011', 5);

INSERT INTO Pacijent (BrojKartona, Ime, Prezime, DatumRodjenja, Pol, Adresa, KontaktTelefon, Email, ImaRFZO, BrojRFZO, IzabraniLekarJMBG)
VALUES ('K001', 'Ana', 'Anić', TO_DATE('1992-01-15', 'YYYY-MM-DD'), 'Z', 'Cvetna 5', '060123456', 'ana.anic@gmail.com', 'D', '1501992715055', '2908003760013');
INSERT INTO Pacijent (BrojKartona, Ime, Prezime, DatumRodjenja, Pol, Adresa, KontaktTelefon, Email, ImaRFZO, BrojRFZO)
VALUES ('K002', 'Ivan', 'Ivanović', TO_DATE('1985-07-22', 'YYYY-MM-DD'), 'M', 'Topolska 18', '061987654', 'ivan.ivanovic@yahoo.com', 'N', NULL);

INSERT INTO OsiguravajucaKuca (Naziv) VALUES ('Generali Osiguranje');
INSERT INTO OsiguravajucaKuca (Naziv) VALUES ('Dunav Osiguranje');

INSERT INTO PolisaOsiguranja (BrojPolise, KucaID, BrojKartona, DatumIsteka)
VALUES ('GEN112233', 1, 'K001', TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO Termin (DatumVreme, Status, PacijentBrojKartona, LekarJMBG, OdeljenjeID)
VALUES (TO_TIMESTAMP('2025-08-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Realizovan', 'K001', '2908003760013', 3);
INSERT INTO Termin (DatumVreme, Status, PacijentBrojKartona, LekarJMBG, OdeljenjeID)
VALUES (TO_TIMESTAMP('2025-08-12 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Realizovan', 'K001', '2811003780512', 4);

INSERT INTO Pregled (OpisTegoba, Dijagnoza, Terapija, Preporuka, TerminID)
VALUES ('Neredovni menstrualni ciklusi i bolovi u donjem delu stomaka.', 'Dismenoreja i moguce hormonsko disbalansiranje.', 'Hormonska terapija - Duphaston 10mg, 1x1 od 16. do 25. dana ciklusa.', 'Pracenje ciklusa naredna 3 meseca. Ultrazvucna kontrola sledeci ciklus.', 1);
INSERT INTO Pregled (OpisTegoba, Dijagnoza, Terapija, Preporuka, TerminID)
VALUES ('Povremeni bol u grudima, ubrzan rad srca i zamaranje pri naporu.', 'Angina pectoris stabilis.', 'Preporučuje se Bisoprolol 5mg 1x1, Aspirin Protect 100mg 1x1.', 'Kontrola za dve nedelje sa uradjenim EKG-om i laboratorijom (lipidi, glukoza). Izbegavati fizicki napor do tada.', 2);

INSERT INTO LaboratorijskaAnaliza (Vrsta, DatumUzorkovanja, DatumRezultata, Rezultat, ReferentneVrednosti, Komentar, PacijentBrojKartona, LaborantJMBG)
VALUES ('Kompletna krvna slika', TO_TIMESTAMP('2025-08-10 08:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-08-10 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Leukociti: 8.5, Eritrociti: 4.7, Hemoglobin: 140', 'Leukociti: 4-10, Eritrociti: 4.2-5.4, Hemoglobin: 120-160', 'Svi parametri u granicama normale.', 'K001', '2410000640013');
INSERT INTO LaboratorijskaAnaliza (Vrsta, DatumUzorkovanja, DatumRezultata, Rezultat, ReferentneVrednosti, Komentar, PacijentBrojKartona, LaborantJMBG)
VALUES ('Lipidni status', TO_TIMESTAMP('2025-08-12 08:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-08-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Holesterol: 6.2, Trigliceridi: 2.1', 'Holesterol: <5.2, Trigliceridi: <1.7', 'Povišene vrednosti, potrebna korekcija ishrane.', 'K001', '2410000640013');
INSERT INTO LaboratorijskaAnaliza (Vrsta, DatumUzorkovanja, DatumRezultata, Rezultat, ReferentneVrednosti, Komentar, PacijentBrojKartona, LaborantJMBG)
VALUES ('Urin - kompletna analiza', TO_TIMESTAMP('2025-08-11 09:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-08-11 12:40:00', 'YYYY-MM-DD HH24:MI:SS'), 'Boja: zuta, Providnost: bistra, pH: 5.5, Glukoza: negativno, Ketoni: +++, Proteini: negativno, Leukociti: negativno, Nitriti: negativno', 'Ketoni: negativno, Glukoza: negativno, Proteini: negativno, pH: 5.0-7.5', 'Prisustvo ketona (+++) može ukazivati na metabolicke promene - savetuje se dodatna obrada glikemije i eventualno testiranje na dijabetes.', 'K002', '2410000640013');

INSERT INTO Pregled_Analiza (PregledID, AnalizaID) VALUES (1, 1);
INSERT INTO Pregled_Analiza (PregledID, AnalizaID) VALUES (2, 2);

INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Specijalisticki pregled - Kardiologija', 5000.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Kompletna krvna slika', 1200.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Ultrazvuk srca', 4500.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Ginekoloski pregled', 4000.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Ginekoloski ultrazvuk', 3500.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Urin kompletna analiza', 800.00);
INSERT INTO Usluga (NazivUsluge, Cena) VALUES ('Lipidni status', 900.00);


INSERT INTO Racun (DatumIzdavanja, UkupanIznos, IznosPacijent, IznosOsiguranje, NacinPlacanja, PacijentBrojKartona, LekarJMBG)
VALUES (TO_DATE('2025-08-10', 'YYYY-MM-DD'), 8700.00, 1200.00, 7500.00, 'Kombinovano', 'K001', '2908003760013');
INSERT INTO Racun (DatumIzdavanja, UkupanIznos, IznosPacijent, IznosOsiguranje, NacinPlacanja, PacijentBrojKartona, LekarJMBG)
VALUES (TO_DATE('2025-08-12', 'YYYY-MM-DD'), 6700.00, 1700.00, 5000.00, 'Kombinovano', 'K001', '2811003780512');

INSERT INTO Stavka_Racuna (RacunID, UslugaID, Kolicina, Popust) VALUES (1, 4, 1, 0);
INSERT INTO Stavka_Racuna (RacunID, UslugaID, Kolicina, Popust) VALUES (1, 5, 1, 0);
INSERT INTO Stavka_Racuna (RacunID, UslugaID, Kolicina, Popust) VALUES (1, 2, 1, 0);

INSERT INTO Stavka_Racuna (RacunID, UslugaID, Kolicina, Popust) VALUES (2, 1, 1, 0);
INSERT INTO Stavka_Racuna (RacunID, UslugaID, Kolicina, Popust) VALUES (2, 7, 1, 0);

INSERT INTO Klinika (Naziv) VALUES ('Poliklinika Nis');
INSERT INTO Klinika (Naziv) VALUES ('Poliklinika Smederevo');
INSERT INTO Klinika (Naziv) VALUES ('Poliklinika Babusnica');

INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (1, 1);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (1, 2);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (1, 3);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (1, 4);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (1, 5);

INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (2, 3);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (2, 4);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (2, 5);

INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (3, 1);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (3, 4);
INSERT INTO Pripada_Klinici(KlinikaID, OdeljenjeID) VALUES (3, 5);

INSERT INTO Sertifikat (Naziv, DatumIzdavanja) VALUES ('Sertifikat za ultrazvucnu dijagnostiku', TO_DATE('2021-06-15', 'YYYY-MM-DD'));
INSERT INTO Sertifikat (Naziv, DatumIzdavanja) VALUES ('Dobra Klinicka Praksa (GCP)', TO_DATE('2020-01-20', 'YYYY-MM-DD'));

INSERT INTO Poseduje_Sertifikat (JMBG_Zaposlenog, SertifikatID) VALUES ('2908003760013', 1);
INSERT INTO Poseduje_Sertifikat (JMBG_Zaposlenog, SertifikatID) VALUES ('2908003760013', 2);
INSERT INTO Poseduje_Sertifikat (JMBG_Zaposlenog, SertifikatID) VALUES ('2811003780512', 2);

INSERT INTO OblastRada (Naziv) VALUES ('Ginekoloska ultrasonografija');
INSERT INTO OblastRada (Naziv) VALUES ('EKG interpretacija');
INSERT INTO OblastRada (Naziv) VALUES ('Biohemijska laboratorijska dijagnostika');

INSERT INTO Pokriva_Oblast (JMBG_Zaposlenog, OblastRadaID) VALUES ('2908003760013', 1); 
INSERT INTO Pokriva_Oblast (JMBG_Zaposlenog, OblastRadaID) VALUES ('2811003780512', 2);
INSERT INTO Pokriva_Oblast (JMBG_Zaposlenog, OblastRadaID) VALUES ('2410000640013', 3);

INSERT INTO KLINIKA_LOKACIJA (KlinikaID, LokacijaID) VALUES (1, 1);
INSERT INTO KLINIKA_LOKACIJA (KlinikaID, LokacijaID) VALUES (2, 2);
INSERT INTO KLINIKA_LOKACIJA (KlinikaID, LokacijaID) VALUES (3, 3);

INSERT INTO Obavlja_Se_U (UslugaID, OdeljenjeID) VALUES (1, 1);
INSERT INTO Obavlja_Se_U (UslugaID, OdeljenjeID) VALUES (5, 2);
INSERT INTO Obavlja_Se_U (UslugaID, OdeljenjeID) VALUES (3, 3);

COMMIT;