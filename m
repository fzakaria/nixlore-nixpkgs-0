From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.snowflake-connector-python: disable timing-sensitive test
Date: Sat, 21 Nov 2026 05:04:49 +0000
Message-ID: <591160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591160
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The test `test_get_application_path_is_fast_on_deep_call_stacks` checks whether a function call takes less than 1.0 ms on average.
On Hydra a value of 1.07 ms was measured, which made the test fail (build [353994254](https://hydra.nixos.org/build/353994254)).

Locally the test passes. The result therefore apparently depends on the current load of the builder and is not reliably reproducible.
Performance thresholds of this kind are particularly prone to fluctuations on shared build systems.

## Change

Disable the timing-sensitive test.
The test is disabled on all platforms, since measuring such a short runtime on shared build systems fundamentally does not yield a reliable test result.

## Tests

`python3Packages.snowflake-connector-python` was built successfully with Python 3.14.

## Impact

Affected dependent packages are, among others:

* `snowflake-cli`
* `dbt-snowflake`
* `snowflake-core`
* `snowflake-sqlalchemy`

Maintainer: @sarahec
Example of a failed Hydra build: [353994254](https://hydra.nixos.org/build/353994254).

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**
Der Test `test_get_application_path_is_fast_on_deep_call_stacks` prüft, ob ein Funktionsaufruf im Durchschnitt weniger als 1,0 ms benötigt.
Auf Hydra wurde ein Wert von 1,07 ms gemessen, wodurch der Test fehlschlug (Build 353994254).
Lokal läuft der Test erfolgreich. Das Ergebnis hängt somit offenbar von der aktuellen Auslastung des Builders ab und ist nicht zuverlässig reproduzierbar.
Performance-Grenzwerte dieser Art sind auf gemeinsam genutzten Build-Systemen besonders anfällig für Schwankungen.

**Änderung**
Den zeitkritischen Test deaktivieren.
Die Deaktivierung gilt auf allen Plattformen, da die Messung einer derart niedrigen Laufzeit auf geteilten Build-Systemen grundsätzlich keine zuverlässige Testaussage liefert.

**Tests**
`python3Packages.snowflake-connector-python` wurde mit Python 3.14 erfolgreich gebaut.

**Auswirkungen**
Betroffene abhängige Pakete sind unter anderem:

* `snowflake-cli`
* `dbt-snowflake`
* `snowflake-core`
* `snowflake-sqlalchemy`

Maintainer: @sarahec
Beispiel eines fehlgeschlagenen Hydra-Builds: 353994254.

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
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591160
base-commit: 912966d6fcce61fdd1352b67813a153fb5e5baf7
