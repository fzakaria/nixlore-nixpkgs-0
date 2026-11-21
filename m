From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-build: use dsymutil from the store
Date: Sat, 21 Nov 2026 11:15:02 +0000
Message-ID: <591138.c7061766589@nixpkgs.nixlore.dev>
In-Reply-To: <591138@nixpkgs.nixlore.dev>
References: <591138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591138#issuecomment-7061766589
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Additional tests

I tested the PR branch at commit `2bf7f5e9` on aarch64-darwin without the Xcode Command Line Tools installed. A MacBook Pro M1 Pro (`gusto`) was used.

All 19 selected packages that use SwiftPM or Swift Build built successfully:

* `xcodegen`
* `swiftformat`
* `dockutil`
* `swift-format`
* `sourcekit-lsp`
* `swiftpm`
* `alt-tab-macos`
* `rectangle`
* `stats`
* `age-plugin-se`
* `xcodes`
* `unxip`
* `protoc-gen-swift`
* `macism`
* `desktoppr`
* `dark-mode-notify`
* `airdrop-cli`
* `cgtcalc`
* `open-apple-macros`

The packages were selected based on the aarch64-darwin build failures listed on zh.fail whose cause is Swift.
22 derivations had to be rebuilt; the remaining dependencies came from the cache.
The build logs no longer contain any errors involving `xcode-select` or `GenerateDSYMFile`.

## nixpkgs-review

In addition, I started a full `nixpkgs-review` run on a Mac mini. However, I had to abort it because the disk space on the 256 GB drive was not sufficient. By then, 238 of 527 derivations had been built.

The failures that occurred up to the abort were not related to `dsymutil`:

* `dotnet-stage0-vmr` (8/9/10/11): MSBuild error while building aspnetcore (`unexpected logger failure`), on which a large part of the .NET packages depends.
* `python3Packages.mpv`: the tests could not find Xvfb.
* `switchfin`: C++ compilation error in yoga.
* `kotatogram-desktop`: build aborted due to lack of disk space.

I did not check whether these failures also occur on `master`.
Since the `nixpkgs-review` run did not complete, I did not tick the corresponding checkbox.

## AI assistance

Claude Code (Claude Opus 5.5) assisted with the test builds and the analysis of the failures. I reviewed the results myself. This text was written by me in German and machine-translated; the original is included below.

Original (German)
**Zusätzliche Tests**
Ich habe den PR-Branch mit Commit `2bf7f5e9` auf aarch64-darwin ohne installierte Xcode Command Line Tools getestet. Verwendet wurde ein MacBook Pro M1 Pro (`gusto`).
Alle 19 ausgewählten Pakete, die SwiftPM bzw. Swift Build verwenden, wurden erfolgreich gebaut:

* `xcodegen`
* `swiftformat`
* `dockutil`
* `swift-format`
* `sourcekit-lsp`
* `swiftpm`
* `alt-tab-macos`
* `rectangle`
* `stats`
* `age-plugin-se`
* `xcodes`
* `unxip`
* `protoc-gen-swift`
* `macism`
* `desktoppr`
* `dark-mode-notify`
* `airdrop-cli`
* `cgtcalc`
* `open-apple-macros`

Die Pakete wurden anhand der auf zh.fail aufgeführten aarch64-darwin-Buildfehler ausgewählt, deren Ursache Swift ist.
22 Ableitungen mussten neu gebaut werden, die übrigen Abhängigkeiten kamen aus dem Cache.
In den Build-Logs treten keine Fehler mit `xcode-select` oder `GenerateDSYMFile` mehr auf.

**nixpkgs-review**
Zusätzlich habe ich einen vollständigen `nixpkgs-review`-Lauf auf einem Mac mini gestartet. Diesen musste ich allerdings abbrechen, weil der Speicherplatz auf der 256-GB-Platte nicht ausreichte. Bis dahin waren 238 von 527 Ableitungen gebaut.
Die bis zum Abbruch aufgetretenen Fehler standen nicht im Zusammenhang mit `dsymutil`:

* `dotnet-stage0-vmr` (8/9/10/11): MSBuild-Fehler beim Bau von aspnetcore (`unexpected logger failure`), von dem ein großer Teil der .NET-Pakete abhängt.
* `python3Packages.mpv`: Die Tests konnten Xvfb nicht finden.
* `switchfin`: C++-Kompilierungsfehler in yoga.
* `kotatogram-desktop`: Build wegen fehlenden Speicherplatzes abgebrochen.

Ob diese Fehler auch auf `master` auftreten, habe ich nicht überprüft.
Da der `nixpkgs-review`-Lauf nicht vollständig abgeschlossen wurde, habe ich die entsprechende Checkbox nicht angehakt.
