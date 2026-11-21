From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.flang: fix build
Date: Sat, 21 Nov 2026 13:59:48 +0000
Message-ID: <588122.c7063739106@nixpkgs.nixlore.dev>
In-Reply-To: <588122@nixpkgs.nixlore.dev>
References: <588122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588122#issuecomment-7063739106
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review result for `aarch64-darwin` (Mac mini M6):

With `nixpkgs-review pr 588122` I got the following results:

Successful (7):

* `flang_21`
* `flang_22`
* `llvmPackages_22.flang-rt`
* `llvmPackages_22.flang-unwrapped`
* `llvmPackages_23.flang`
* `llvmPackages_23.flang-rt`
* `llvmPackages_23.flang-unwrapped`

Failed (3):

* `flang` (top-level)
* `llvmPackages_20.flang-rt`
* `llvmPackages_20.flang-unwrapped`

The three failures are not caused by this PR. They also occur on `master`.

The cause is a pre-existing problem with LLVM 20: the source derivations `flang-src-20.1.8` and `flang-rt-src-20.1.8` try to copy the directory `flang-rt/` from the LLVM monorepo. However, this directory only exists since LLVM 21. In LLVM 20, the runtime is still located under `flang/runtime`.

I have opened a separate PR for this: #591331.

It switches the top-level package `flang` to the default version `llvmPackages` (currently LLVM 21) and marks the LLVM 20 variants as `meta.broken`.

From my point of view, the changes of this PR are thus successfully tested on aarch64-darwin for LLVM 21, 22 and 23. The results give me no reason for further objections to the changes.

I attach the full `nixpkgs-review` report below as a collapsible section.

## AI assistance

Claude Code (Claude Opus 5.5) assisted with the review build and the analysis of the failures. I reviewed the results myself. This text was written by me in German and machine-translated; the original is included below.

nixpkgs-review report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588122`
Commit: `02e210d141eeba273e9ca9a35302124263c839cd`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- flang
- llvmPackages_20.flang-rt
- llvmPackages_20.flang-unwrapped

  :white_check_mark: 7 packages built:

- flang_21
- flang_22
- llvmPackages_22.flang-rt
- llvmPackages_22.flang-unwrapped
- llvmPackages_23.flang
- llvmPackages_23.flang-rt
- llvmPackages_23.flang-unwrapped

Original (German)
Review-Ergebnis für `aarch64-darwin` (Mac mini M6):
Mit `nixpkgs-review pr 588122` habe ich folgende Ergebnisse erhalten:

Erfolgreich (7):

* `flang_21`
* `flang_22`
* `llvmPackages_22.flang-rt`
* `llvmPackages_22.flang-unwrapped`
* `llvmPackages_23.flang`
* `llvmPackages_23.flang-rt`
* `llvmPackages_23.flang-unwrapped`

Fehlgeschlagen (3):

* `flang` (Top-Level)
* `llvmPackages_20.flang-rt`
* `llvmPackages_20.flang-unwrapped`

Die drei Fehler sind nicht durch diesen PR verursacht. Sie treten auch auf `master` auf.
Ursache ist ein bereits bestehendes Problem mit LLVM 20: Die Source-Ableitungen `flang-src-20.1.8` und `flang-rt-src-20.1.8` versuchen, das Verzeichnis `flang-rt/` aus dem LLVM-Monorepo zu kopieren. Dieses Verzeichnis existiert jedoch erst ab LLVM 21. Bei LLVM 20 liegt die Laufzeit noch unter `flang/runtime`.
Dafür habe ich einen separaten PR eröffnet: #591331.
Dieser stellt das Top-Level-Paket `flang` auf die Standardversion `llvmPackages` (aktuell LLVM 21) um und markiert die LLVM-20-Varianten als `meta.broken`.
Damit sind aus meiner Sicht die Änderungen dieses PRs auf aarch64-darwin für LLVM 21, 22 und 23 erfolgreich getestet. Die Ergebnisse geben mir keinen Anlass zu weiteren Einwänden gegen die Änderungen.
Den vollständigen `nixpkgs-review`-Bericht hänge ich unten aufklappbar an.

**KI-Unterstützung**
Claude Code (Claude Opus 5.5) hat beim Review-Build und bei der Analyse der Fehler unterstützt. Ich habe die Ergebnisse selbst überprüft.
