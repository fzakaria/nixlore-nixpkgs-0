From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flang: use default llvmPackages, mark LLVM 20 flang broken
Date: Sat, 21 Nov 2026 13:59:46 +0000
Message-ID: <591331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591331
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR fixes the currently broken default configuration of `flang` in nixpkgs.

## Problem

The top-level package `flang` currently points to `llvmPackages_20.flang`.

Since the switch to a standalone `flang` package in NixOS/nixpkgs#452306 (commit `1ba36147`), the source derivations of `flang` and `flang-rt` copy the directory `flang-rt/` from the LLVM monorepo.

However, this directory only exists since LLVM 21. In LLVM 20, the runtime was still located under `flang/runtime`.

As a result, already the source builds of LLVM 20 fail:
```text
cp: cannot stat '.../flang-rt': No such file or directory
```
Affected are:

* `flang-src-20.1.8`
* `flang-rt-src-20.1.8`

The failure occurs across platforms. `zh.fail` lists `flang-src-20.1.8` as a failure cause for, among others, `x86_64-linux` and `aarch64-darwin`.

On Hydra, the package has been at `Dependency failed` in the recent builds.

## Change

1. The top-level package `flang` now uses `llvmPackages.flang` instead of `llvmPackages_20.flang`.
   This way, `flang` follows the default LLVM version, as is already the case for `llvm`, `lldb` and `libllvm`. Currently this is LLVM 21.1.8.
2. `flang` and `flang-rt` are marked as `meta.broken` for LLVM versions lower than 21.
   The reason is commented directly in each package.
   This gives users a clear indication, instead of running into the problem only when copying the non-existent source directory fails.

Full support for LLVM 20 would require building the runtime from the old directory `flang/runtime`. This is deliberately not part of this PR.

## Relation to NixOS/nixpkgs#588122

The bug became visible during the review of NixOS/nixpkgs#588122 by @balsoft.

The two PRs address different aspects, however, and do not overlap:

* NixOS/nixpkgs#588122 changes the driver patches and the `cp` calls in `flang-rt`.
* This PR corrects the default version of `flang` and marks incompatible LLVM versions as broken.

The bug is neither caused by NixOS/nixpkgs#588122 nor fixed by its changes.

## Rebuilds

No additional rebuilds are caused:

* Changing `meta.broken` does not change the derivations.
* The new top-level `flang` points to the same derivation as `llvmPackages_21.flang`.
* The corresponding LLVM 21 derivation is already in the cache.

## Tests

Verified successfully on aarch64-darwin:

* Top-level `flang` uses version 21.1.8.
* The derivation matches `llvmPackages_21.flang` on `master`.
* `llvmPackages_20.flang-unwrapped`, `llvmPackages_20.flang-rt` and `flang_20` report `meta.broken = true`.
* LLVM 21 is not marked as broken.
* A Fortran hello world was compiled and run successfully:

  ```fortran
  program hello
    print *, "Hello from flang"
  end program hello
  ```
  Output:

  ```text
  Hello from flang
  ```
  `flang --version`:

  ```text
  flang version 21.1.8
  ```
* `nixfmt` reports no formatting issues.

ZHF: #584347

## Maintainer

@acture (flang)

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, developing the patch and the test builds. I reviewed and understood the changes myself. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Beschreibung**
Dieser PR behebt die derzeit fehlerhafte Standardkonfiguration von `flang` in nixpkgs.

**Problem**
Das Top-Level-Paket `flang` verweist derzeit auf `llvmPackages_20.flang`.
Seit der Umstellung auf ein eigenständiges `flang`-Paket in NixOS/nixpkgs#452306 (Commit `1ba36147`) kopieren die Quell-Ableitungen von `flang` und `flang-rt` das Verzeichnis `flang-rt/` aus dem LLVM-Monorepo.
Dieses Verzeichnis existiert allerdings erst seit LLVM 21. In LLVM 20 befand sich die Laufzeit noch unter `flang/runtime`.
Daher schlagen bereits die Source-Fetching-Builds von LLVM 20 fehl:
```text
cp: cannot stat '.../flang-rt': No such file or directory
```
Betroffen sind:

* `flang-src-20.1.8`
* `flang-rt-src-20.1.8`

Der Fehler tritt plattformübergreifend auf. `zh.fail` führt `flang-src-20.1.8` unter anderem für `x86_64-linux` und `aarch64-darwin` als Fehlerursache auf.
Auf Hydra steht das Paket in den letzten Builds auf `Dependency failed`.

**Änderung**

1. Das Top-Level-Paket `flang` verwendet jetzt `llvmPackages.flang` anstelle von `llvmPackages_20.flang`.
   Damit folgt `flang` der Standard-LLVM-Version, wie es bereits bei `llvm`, `lldb` und `libllvm` der Fall ist. Aktuell ist das LLVM 21.1.8.
2. `flang` und `flang-rt` werden für LLVM-Versionen kleiner als 21 als `meta.broken` markiert.
   Die Begründung ist jeweils direkt im Paket kommentiert.
   Dadurch erhalten Nutzer eine klare Kennzeichnung, anstatt erst beim fehlgeschlagenen Kopieren des nicht vorhandenen Quellverzeichnisses auf das Problem zu stoßen.

Eine vollständige Unterstützung von LLVM 20 würde erfordern, die Laufzeit aus dem alten Verzeichnis `flang/runtime` zu bauen. Das ist bewusst nicht Bestandteil dieses PRs.

**Verhältnis zu NixOS/nixpkgs#588122**
Der Fehler wurde im Rahmen des Reviews von NixOS/nixpkgs#588122 von @balsoft sichtbar.
Die beiden PRs behandeln jedoch unterschiedliche Aspekte und überschneiden sich nicht:

* NixOS/nixpkgs#588122 ändert die Treiber-Patches und die `cp`-Aufrufe in `flang-rt`.
* Dieser PR korrigiert die Standardversion von `flang` und kennzeichnet inkompatible LLVM-Versionen als broken.

Der Fehler wird weder durch NixOS/nixpkgs#588122 verursacht noch durch dessen Änderungen behoben.

**Neubauten**
Es entstehen keine zusätzlichen Neubauten:

* Die Änderung von `meta.broken` verändert die Ableitungen nicht.
* Das neue Top-Level-`flang` verweist auf dieselbe Ableitung wie `llvmPackages_21.flang`.
* Die entsprechende LLVM-21-Ableitung ist bereits im Cache vorhanden.

**Tests**
Auf aarch64-darwin erfolgreich überprüft:

* Top-Level-`flang` verwendet Version 21.1.8.
* Die Ableitung entspricht `llvmPackages_21.flang` auf `master`.
* `llvmPackages_20.flang-unwrapped`, `llvmPackages_20.flang-rt` und `flang_20` melden `meta.broken = true`.
* LLVM 21 ist nicht als broken markiert.
* Ein Fortran-Hello-World wurde erfolgreich kompiliert und ausgeführt:

  ```fortran
  program hello
    print *, "Hello from flang"
  end program hello
  ```
  Ausgabe:

  ```text
  Hello from flang
  ```
  `flang --version`:

  ```text
  flang version 21.1.8
  ```
* `nixfmt` meldet keine Formatierungsprobleme.

**ZHF**
Bezug zu NixOS/nixpkgs#584347.

**Maintainer**
@acture (flang)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591331
base-commit: 2f81a89c9385da3ee415c204d1ca605103130cd2
