From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.matrix: skip ps-based pty tests on darwin
Date: Sat, 21 Nov 2026 13:01:25 +0000
Message-ID: <591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591285
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR fixes failing PTY tests of `ocamlPackages.matrix` on Darwin.

Reference: NixOS/nixpkgs#590396 and the review hint by @toastal about using an environment variable.

## Problem

Two tests in `test_runtime_pty.ml` fail on Darwin:

* `SIGTSTP stops the job`
* `continued in the background, it stops again`

The tests determine the process state and CPU time using:
```bash
ps -o state= -o time=
```
According to a comment in the upstream code, information from `/proc` is used for this on Linux, while on other platforms, for example macOS, `ps(1)` is used.

Under Nix, this causes two problems:

* Without an available `ps`, the tests fail with `ENOENT`.
* With the `ps` from `adv_cmds` provided by nixpkgs, `ps: time: requires entitlement` appears, since only the Apple-signed `/bin/ps` is allowed to read this process information.

The failure blocks, among others, the following packages:

* `mosaic`
* `console`
* `console-eio`
* `k7`
* `nixtamal`

Hydra build: [354003743](https://hydra.nixos.org/build/354003743)

## Change

On Darwin, an additional `postPatch` uses `sed` to remove exactly the two affected test entries from the test list in `test_runtime_pty.ml`.

A comment in the patch explains the reason for this platform-specific restriction.

All other signal tests remain unchanged.

On Linux, the test list is not changed. There, the tests can continue to use the process information from `/proc`.

## Why not `WINDTRAP_EXCLUDE`?

The environment variable `WINDTRAP_EXCLUDE` only supports a single pattern.

A common pattern that matches only the two affected tests does not exist. Patterns such as `stops` or `the job` would also exclude other tests.

The only fitting grouping would be `Signals`, but this group exists twice and contains eleven tests in total. Nine of them pass on Darwin and should continue to run.

Therefore, removing exactly the two affected test entries is the more precise solution.

## Relation to NixOS/nixpkgs#590396

This PR and NixOS/nixpkgs#590396 touch different files:

* This PR changes `pkgs/development/ocaml-modules/mosaic/matrix.nix`.
* NixOS/nixpkgs#590396 changes `pkgs/development/ocaml-modules/mosaic/default.nix`.

The changes therefore do not overlap. The test names in question are also identical in version 0.3.0.

## Tests

Tested successfully on aarch64-darwin:

* `matrix.runtime.pty`: all 15 remaining tests passed.
* `matrix`
* `mosaic`
* `console`
* `console-eio`
* `k7`
* `nixtamal`

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, developing the patch and the test builds. I reviewed and understood the changes myself. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Beschreibung**
Dieser PR behebt fehlgeschlagene PTY-Tests von `ocamlPackages.matrix` auf Darwin.
Bezug: NixOS/nixpkgs#590396 und den Review-Hinweis von @toastal zur Verwendung einer Umgebungsvariable.

**Problem**
Zwei Tests in `test_runtime_pty.ml` schlagen auf Darwin fehl:

* `SIGTSTP stops the job`
* `continued in the background, it stops again`

Die Tests ermitteln Prozessstatus und CPU-Zeit mithilfe von:
```bash
ps -o state= -o time=
```
Laut Kommentar im Upstream-Code werden dafür unter Linux Informationen aus `/proc` verwendet, während auf anderen Plattformen, beispielsweise macOS, `ps(1)` zum Einsatz kommt.
Dabei gibt es unter Nix zwei Probleme:

* Ohne ein verfügbares `ps` schlagen die Tests mit `ENOENT` fehl.
* Mit dem von nixpkgs bereitgestellten `ps` aus `adv_cmds` erscheint `ps: time: requires entitlement`, da nur das von Apple signierte `/bin/ps` diese Prozessinformationen lesen darf.

Der Fehler blockiert unter anderem folgende Pakete:

* `mosaic`
* `console`
* `console-eio`
* `k7`
* `nixtamal`

Hydra-Build: 354003743

**Änderung**
Auf Darwin entfernt ein zusätzliches `postPatch` mittels `sed` gezielt die beiden betroffenen Testeinträge aus der Testliste in `test_runtime_pty.ml`.
Ein Kommentar im Patch erläutert den Grund für diese plattformspezifische Einschränkung.
Alle übrigen Signal-Tests bleiben unverändert.
Unter Linux wird die Testliste nicht verändert. Dort können die Tests weiterhin die Prozessinformationen aus `/proc` verwenden.

**Warum nicht `WINDTRAP_EXCLUDE`?**
Die Umgebungsvariable `WINDTRAP_EXCLUDE` unterstützt nur ein einzelnes Muster.
Ein gemeinsames Muster, das ausschließlich die beiden betroffenen Tests erfasst, existiert nicht. Muster wie `stops` oder `the job` würden auch andere Tests ausschließen.
Die einzige passende Gruppierung wäre `Signals`, allerdings existiert diese Gruppe zweimal und umfasst insgesamt elf Tests. Neun davon bestehen auf Darwin und sollen weiterhin ausgeführt werden.
Deshalb ist das gezielte Entfernen der beiden Testeinträge die präzisere Lösung.

**Verhältnis zu NixOS/nixpkgs#590396**
Dieser PR und NixOS/nixpkgs#590396 betreffen unterschiedliche Dateien:

* Dieser PR ändert `pkgs/development/ocaml-modules/mosaic/matrix.nix`.
* NixOS/nixpkgs#590396 ändert `pkgs/development/ocaml-modules/mosaic/default.nix`.

Die Änderungen überschneiden sich daher nicht. Die betreffenden Testnamen sind auch in Version 0.3.0 identisch.

**Tests**
Erfolgreich auf aarch64-darwin getestet:

* `matrix.runtime.pty`: alle 15 verbleibenden Tests bestanden.
* `matrix`
* `mosaic`
* `console`
* `console-eio`
* `k7`
* `nixtamal`

**ZHF**
Bezug zu NixOS/nixpkgs#584347.

**KI-Unterstützung**
Claude Code (Claude Opus 5.5) hat bei der Fehlersuche, der Entwicklung des Patches und den Test-Builds unterstützt. Ich habe die Änderungen selbst überprüft und verstanden.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591285
base-commit: b4086cdae3a9da6085c6098fc380ae6056fb6b96
