From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] casacore: fix build with libc++
Date: Sat, 21 Nov 2026 05:04:42 +0000
Message-ID: <591158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591158
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`casacore` fails to compile on Darwin with Clang and libc++.

In `casa/Arrays/Array2Math.cc`, `std::abs<float>` and `std::abs<double>` respectively are passed as a function argument to `arrayTransform`.

With Clang and libc++ this leads to the following compiler error:

`no matching function for call to 'arrayTransform'`

The template argument `UnaryOperator` cannot be deduced.

On Linux with GCC and libstdc++ the problem does not occur. There the package builds successfully.

Example of a failed Hydra build: [352354760](https://hydra.nixos.org/build/352354760).

## Change

Pick the corresponding upstream fix from casacore/casacore#1479 (commit `14b62e2e`) via `fetchpatch`.

The fix replaces passing `std::abs<T>` directly with a lambda, which allows the template arguments to be deduced correctly.

The fix is already included in casacore 3.8.1 and 3.8.2. However, nixpkgs currently still uses version 3.8.0.

A full update to 3.8.2 would be an alternative, but would be a larger change for fixing this ZHF problem.

The package already uses `fetchpatch` for other upstream fixes, among others for Dysco and GCC 16. Picking the targeted upstream commit thus follows the existing pattern.

## Tests

`casacore` built successfully on aarch64-darwin.
`casatools` was not tested, since its build is very large.

## Impact

On Darwin, the following packages are affected:

* `casatools` (Python 3.13 and 3.14)
* `casatasks` (Python 3.13 and 3.14)
* `casacpp`

The change causes rebuilds of `casacore` and packages depending on it on all platforms. The number of affected packages is manageable, though.

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**

`casacore` schlägt auf Darwin beim Kompilieren mit Clang und libc++ fehl.

In `casa/Arrays/Array2Math.cc` werden `std::abs<float>` beziehungsweise `std::abs<double>` als Funktionsargument an `arrayTransform` übergeben.

Mit Clang und libc++ führt dies zu folgendem Compilerfehler:

`no matching function for call to 'arrayTransform'`

Dabei kann das Template-Argument `UnaryOperator` nicht abgeleitet werden.

Unter Linux mit GCC und libstdc++ tritt das Problem nicht auf. Dort baut das Paket erfolgreich.

Beispiel eines fehlgeschlagenen Hydra-Builds: 352354760.

**Änderung**

Den entsprechenden Upstream-Fix aus casacore/casacore#1479 (Commit `14b62e2e`) mittels `fetchpatch` übernehmen.

Der Fix ersetzt die direkte Übergabe von `std::abs<T>` durch ein Lambda, wodurch die Template-Argumente korrekt abgeleitet werden können.

Die Korrektur ist bereits in casacore 3.8.1 und 3.8.2 enthalten. nixpkgs verwendet derzeit allerdings noch Version 3.8.0.

Ein vollständiges Update auf 3.8.2 wäre eine Alternative, stellt für die Behebung dieses ZHF-Problems jedoch einen größeren Eingriff dar.

Das Paket verwendet bereits `fetchpatch` für andere Upstream-Korrekturen, unter anderem für Dysco und GCC 16. Die Übernahme des gezielten Upstream-Commits folgt somit dem bestehenden Muster.

**Tests**
`casacore` erfolgreich auf aarch64-darwin gebaut.
`casatools` wurde nicht getestet, da der Build sehr umfangreich ist.

**Auswirkungen**

Auf Darwin sind folgende Pakete betroffen:

* `casatools` (Python 3.13 und 3.14)
* `casatasks` (Python 3.13 und 3.14)
* `casacpp`

Die Änderung führt zu Neubauten von `casacore` und davon abhängigen Paketen auf allen Plattformen. Die Anzahl der betroffenen Pakete ist allerdings überschaubar.

ZHF: #584347

**KI-Unterstützung**
Claude Code (Claude Opus 5.5) hat bei der Fehlersuche, der Analyse der Hydra-Logs, der Entwicklung des Patches und den Test-Builds unterstützt. Ich habe die Änderungen selbst überprüft und verstanden. Der Commit enthält einen `Assisted-by`-Trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591158
base-commit: 912966d6fcce61fdd1352b67813a153fb5e5baf7
