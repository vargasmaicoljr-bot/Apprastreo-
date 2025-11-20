-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 20-11-2025 a las 03:42:00
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `aplicacionrastreo`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informeubicación`
--

CREATE TABLE `informeubicación` (
  `informe_id` int(11) NOT NULL,
  `rastreador_id` int(11) NOT NULL,
  `latitud` decimal(9,6) NOT NULL,
  `longitud` decimal(9,6) NOT NULL,
  `fecha_hora` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informeubicación`
--

INSERT INTO `informeubicación` (`informe_id`, `rastreador_id`, `latitud`, `longitud`, `fecha_hora`) VALUES
(1, 1, 4.711001, -74.071950, '2025-11-19 10:00:00'),
(2, 1, 4.711500, -74.071700, '2025-11-19 10:05:00'),
(3, 2, 4.705000, -74.080000, '2025-11-18 14:10:00'),
(4, 3, 4.720500, -74.050400, '2025-11-17 09:15:00'),
(5, 4, 4.650900, -74.130200, '2025-11-19 11:20:00'),
(6, 5, 4.700100, -74.145700, '2025-11-18 12:30:00'),
(7, 6, 4.625800, -74.099900, '2025-11-17 13:45:00'),
(8, 7, 4.740800, -74.059900, '2025-11-19 15:10:00'),
(9, 8, 4.715990, -74.084900, '2025-11-18 16:05:00'),
(10, 9, 4.637800, -74.082900, '2025-11-17 17:25:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rastreador`
--

CREATE TABLE `rastreador` (
  `rastreador_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `nombre_del_rastreador` varchar(100) NOT NULL,
  `modelo_de_rastreador` varchar(100) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `último_informe` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rastreador`
--

INSERT INTO `rastreador` (`rastreador_id`, `usuario_id`, `nombre_del_rastreador`, `modelo_de_rastreador`, `activo`, `último_informe`) VALUES
(1, 1, 'TrackerMoto01', 'TM-500', 1, '2025-11-19'),
(2, 1, 'TrackerCar01', 'TC-200', 1, '2025-11-18'),
(3, 2, 'TrackerDog01', 'TD-100', 1, '2025-11-17'),
(4, 3, 'TrackerBike01', 'TB-700', 1, '2025-11-19'),
(5, 4, 'TrackerPackage01', 'TP-300', 1, '2025-11-18'),
(6, 5, 'TrackerSmart01', 'TS-90', 1, '2025-11-19'),
(7, 6, 'TrackerMoto02', 'TM-550', 1, '2025-11-17'),
(8, 7, 'TrackerCar02', 'TC-210', 1, '2025-11-19'),
(9, 8, 'TrackerBag01', 'TB-150', 1, '2025-11-18'),
(10, 9, 'TrackerBike02', 'TB-710', 1, '2025-11-17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `usuario_id` int(11) NOT NULL,
  `nombre_de_usuario` varchar(100) NOT NULL,
  `contraseña` varchar(100) NOT NULL,
  `correo_electrónico` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`usuario_id`, `nombre_de_usuario`, `contraseña`, `correo_electrónico`) VALUES
(1, 'michael_j', 'pass123', 'michael@example.com'),
(2, 'laura_g', 'clave456', 'laura@example.com'),
(3, 'carlos_r', 'segura789', 'carlos@example.com'),
(4, 'andrea_s', 'andrea2025', 'andrea@example.com'),
(5, 'juan_p', 'jp4432', 'juanp@example.com'),
(6, 'veronica_m', 'vero852', 'veronica@example.com'),
(7, 'esteban_t', 'esteban14', 'esteban@example.com'),
(8, 'sofia_l', 'sofia999', 'sofia@example.com'),
(9, 'marco_d', 'marcoqwe', 'marco@example.com'),
(10, 'paula_h', 'paula22', 'paula@example.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `zona`
--

CREATE TABLE `zona` (
  `zona_id` int(11) NOT NULL,
  `nombre_de_la_zona` varchar(100) NOT NULL,
  `latitud` decimal(9,6) NOT NULL,
  `longitud` decimal(9,6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `zona`
--

INSERT INTO `zona` (`zona_id`, `nombre_de_la_zona`, `latitud`, `longitud`) VALUES
(1, 'Centro', 4.710989, -74.072090),
(2, 'Zona Norte', 4.740120, -74.050880),
(3, 'Zona Sur', 4.620220, -74.100330),
(4, 'Zona Industrial', 4.653441, -74.140230),
(5, 'Aeropuerto', 4.701590, -74.146900),
(6, 'Parque Central', 4.715330, -74.084440),
(7, 'Universidad', 4.637220, -74.083170),
(8, 'Terminal', 4.642850, -74.096300),
(9, 'Residencial A', 4.725900, -74.060200),
(10, 'Residencial B', 4.732100, -74.065000);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `informeubicación`
--
ALTER TABLE `informeubicación`
  ADD PRIMARY KEY (`informe_id`),
  ADD KEY `fk_informe_rastreador` (`rastreador_id`);

--
-- Indices de la tabla `rastreador`
--
ALTER TABLE `rastreador`
  ADD PRIMARY KEY (`rastreador_id`),
  ADD KEY `fk_rastreador_usuario` (`usuario_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`usuario_id`),
  ADD UNIQUE KEY `nombre_de_usuario` (`nombre_de_usuario`),
  ADD UNIQUE KEY `correo_electrónico` (`correo_electrónico`);

--
-- Indices de la tabla `zona`
--
ALTER TABLE `zona`
  ADD PRIMARY KEY (`zona_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `informeubicación`
--
ALTER TABLE `informeubicación`
  MODIFY `informe_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `rastreador`
--
ALTER TABLE `rastreador`
  MODIFY `rastreador_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `usuario_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `zona`
--
ALTER TABLE `zona`
  MODIFY `zona_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `informeubicación`
--
ALTER TABLE `informeubicación`
  ADD CONSTRAINT `fk_informe_rastreador` FOREIGN KEY (`rastreador_id`) REFERENCES `rastreador` (`rastreador_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `rastreador`
--
ALTER TABLE `rastreador`
  ADD CONSTRAINT `fk_rastreador_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`usuario_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
