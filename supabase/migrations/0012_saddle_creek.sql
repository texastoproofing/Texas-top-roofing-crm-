-- Georgetown: Saddle Creek (vecindario de la oficina, 1029 Paddock Lane). 36 calles, ordenadas de la más cercana a la más lejana
-- de la franja de granizo ≥1.75" de HailPoint del 22-23 abr 2025 (0.9 a 1.7 km). Se puede volver a ejecutar.
insert into public.territories (code,name,city,zip,hail,storm_date,priority,schedule,description) values ('G1','Saddle Creek','Georgetown','78626','1.00–1.75″','2025-04-22',0,'Enero–abril 2027','Vecindario de la oficina. Granizo 22 abr 2025 (Saddle Creek, el más golpeado según la prensa) y 18 abr 2026 (1″ al sureste de Georgetown). Plazo de reclamo de muchas pólizas: abril 2027.') on conflict (code) do nothing;
insert into public.territory_streets (territory_id,name,position)
select t.id, v.name, v.pos from public.territories t, (values
  ('Pindos Pony Way',0),
  ('Lasino Drive',1),
  ('Alamar Knot Way',2),
  ('Yearling Way',3),
  ('Arabian Colt Drive',4),
  ('Whinny Way',5),
  ('Furlong Drive',6),
  ('Catlett Creek Road',7),
  ('White Steppe Way',8),
  ('Vanner Path',9),
  ('Stride Lane',10),
  ('Saddle Club Drive',11),
  ('Sidesaddle Drive',12),
  ('Bell Boot Pass',13),
  ('Gidran Trail',14),
  ('Peruvian Lane',15),
  ('Saddlecreek Avenue',16),
  ('Gooseneck Lane',17),
  ('Bell Gin Road',18),
  ('Falabella Trail',19),
  ('Warlander Way',20),
  ('Woodhull Avenue',21),
  ('Dedina Drive',22),
  ('Whippletree Trail',23),
  ('Bridle Creek Drive',24),
  ('Muster Bend',25),
  ('Daisy Cutter Crossing',26),
  ('Pentro Path',27),
  ('Spanish Foal Trail',28),
  ('Concho Brook Bend',29),
  ('Paddock Lane',30),
  ('Split Rein Drive',31),
  ('Konik Road',32),
  ('Rearing Mare Pass',33),
  ('Kimblewick Drive',34),
  ('Nokota Bend',35)
) as v(name,pos) where t.code='G1'
on conflict (territory_id,name) do nothing;

-- REVERTIR:
-- delete from public.territories where code='G1';
