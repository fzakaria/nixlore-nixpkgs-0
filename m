From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swiftPackages.swift-build: use dsymutil from the store
Date: Sat, 21 Nov 2026 03:28:44 +0000
Message-ID: <591138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591138
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Since around November 20, numerous packages built with SwiftPM have been failing on Hydra on aarch64-darwin, among them `xcodegen`, `swiftformat` and `dockutil`.

SwiftPM 6.4 uses Swift Build by default. For release builds, Swift Build generates dSYM files and invokes `dsymutil` for this without an explicit path. As a result, `/usr/bin/dsymutil` is used. This is merely Apple's xcrun stub, which requires the Xcode Command Line Tools to be installed.

This leads to different results depending on the builder configuration:

* `norwegian-blue` (apparently with the CLT installed) builds the affected packages successfully.
* `kind-lumiere` (without the CLT) fails with `xcode-select: error: No developer tools were found`.

The build therefore depends on a tool outside the Nix store and is not fully reproducible.

## Change

`0001-replace-impure-paths.patch` is extended to redirect the invocation of `dsymutil` in `Sources/SWBUniversalPlatform/Specs/BuiltInCompilers.xcspec` to `@llvm@/bin/dsymutil`.

The LLVM from Swift's LLVM fork is already used for other tools such as `llvm-strip`, `llvm-ar`, `llvm-bitcode-strip` and `llvm-libtool-darwin`. The change thus follows the existing pattern and removes another impure tool path.

An alternative would be to disable dSYM generation in `swiftpmHook`. However, that would change the build behaviour instead of merely removing the dependency on an external path.

## Tests

Tested on aarch64-darwin without the Xcode Command Line Tools installed (Mac mini M6), under conditions comparable to `kind-lumiere`.

Built successfully:

* `swift-build`
* `xcodegen` 2.44.1
* `swiftformat` 0.64.7
* `dockutil` 3.1.3

All resulting binaries start and print their version correctly.
The output of `swift-build` confirms that `/nix/store/…-llvm-21.0.0/bin/dsymutil` is now used.
Linux was not tested.

## Impact

The change affects approximately 314 jobs on aarch64-darwin and 15 jobs on x86_64-linux, so it targets `master`.
Swift is currently the largest cause of failures among the Darwin builds on zh.fail.

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**
Seit etwa dem 20.11. schlagen auf Hydra zahlreiche mit SwiftPM gebaute Pakete auf aarch64-darwin fehl. Betroffen sind unter anderem `xcodegen`, `swiftformat` und `dockutil`.
SwiftPM 6.4 verwendet standardmäßig Swift Build. Bei Release-Builds erzeugt Swift Build dSYM-Dateien und ruft dafür `dsymutil` ohne expliziten Pfad auf. Dadurch wird `/usr/bin/dsymutil` verwendet. Dabei handelt es sich lediglich um Apples xcrun-Platzhalter, der installierte Xcode Command Line Tools voraussetzt.
Das führt zu unterschiedlichen Ergebnissen abhängig von der Builder-Konfiguration:

* `norwegian-blue` (offenbar mit installierten CLT) baut die betroffenen Pakete erfolgreich.
* `kind-lumiere` (ohne CLT) schlägt mit `xcode-select: error: No developer tools were found` fehl.

Der Build hängt damit von einem Werkzeug außerhalb des Nix-Stores ab und ist nicht vollständig reproduzierbar.

**Änderung**
`0001-replace-impure-paths.patch` wird erweitert, um in `Sources/SWBUniversalPlatform/Specs/BuiltInCompilers.xcspec` den Aufruf von `dsymutil` auf `@llvm@/bin/dsymutil` umzuleiten.
Das LLVM aus Swifts LLVM-Fork wird bereits für andere Werkzeuge wie `llvm-strip`, `llvm-ar`, `llvm-bitcode-strip` und `llvm-libtool-darwin` verwendet. Die Änderung folgt somit dem bestehenden Muster und beseitigt einen weiteren unreinen Tool-Pfad.
Eine Alternative wäre, die dSYM-Erzeugung im `swiftpmHook` abzuschalten. Das würde allerdings das Build-Verhalten verändern, anstatt lediglich die Abhängigkeit von einem externen Pfad zu beseitigen.

**Tests**
Getestet auf aarch64-darwin ohne installierte Xcode Command Line Tools (Mac mini M6), unter vergleichbaren Bedingungen wie auf `kind-lumiere`.
Erfolgreich gebaut:

* `swift-build`
* `xcodegen` 2.44.1
* `swiftformat` 0.64.7
* `dockutil` 3.1.3

Alle erzeugten Binaries starten und geben ihre Version korrekt aus.
Die Ausgabe von `swift-build` bestätigt, dass nun `/nix/store/…-llvm-21.0.0/bin/dsymutil` verwendet wird.
Linux wurde nicht getestet.

**Auswirkungen**
Die Änderung betrifft ungefähr 314 Jobs auf aarch64-darwin sowie 15 Jobs auf x86_64-linux. Daher geht der PR gegen `master`.
Swift ist derzeit die größte Fehlerursache unter den Darwin-Builds auf zh.fail.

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
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591138
base-commit: 4284f54e11168ae5df7348de57087b10102051df
