From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.TestLWPUserAgent: skip network tests
Date: Sat, 21 Nov 2026 03:28:47 +0000
Message-ID: <591139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591139
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The test `t/06-network-fallback.t` performs real HTTP requests to `http://nghttp2.org/httpbin/redirect-to?...` and expects an HTTP 302 response.
However, the external service currently responds with HTTP 502. This was additionally verified with curl on November 21. As a result, 7 of 29 subtests fail.

The problem affects Darwin only:

* On Linux, the sandbox prevents network access. `Test::RequiresInternet` detects this and skips the test.
* The Darwin builders build without a sandbox. The network test is therefore actually run there and fails.

The failures occurred, among others, in Hydra builds [352451393](https://hydra.nixos.org/build/352451393) (Nov 7) and [351777699](https://hydra.nixos.org/build/351777699) (Oct 31). The last known successful build was [349517834](https://hydra.nixos.org/build/349517834) on Oct 17.
Four packages depend on this package (eight Hydra jobs, via `perlPackages` and `perl5Packages`): Catmandu, CSS-Inliner, Net-Amazon-S3 and Selenium-Remote-Driver.

## Change

`NO_NETWORK_TESTING=1` is set in `preCheck`.
This is the environment variable the test itself provides for skipping network-dependent tests (see `skip_all` in `t/06-network-fallback.t`).
A comparable approach is already used in `perl-packages.nix` for LWP.
The effective test behaviour thus stays the same: on Linux the test is already skipped anyway, and on Darwin it is now reliably skipped as well.

## Tests

Tested on aarch64-darwin:

* The network test is skipped.
* The test suite passes.
* Catmandu builds successfully.
* CSS-Inliner builds successfully.
* Net-Amazon-S3 builds successfully.
* Selenium-Remote-Driver builds successfully.

Linux was not tested.

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**
Der Test `t/06-network-fallback.t` führt echte HTTP-Anfragen an `http://nghttp2.org/httpbin/redirect-to?...` aus und erwartet eine HTTP-302-Antwort.
Der externe Dienst antwortet derzeit jedoch mit HTTP 502. Dies wurde am 21.11. zusätzlich mit curl überprüft. Dadurch schlagen 7 von 29 Untertests fehl.
Das Problem betrifft ausschließlich Darwin:

* Unter Linux verhindert die Sandbox den Netzwerkzugriff. `Test::RequiresInternet` erkennt dies und überspringt den Test.
* Die Darwin-Builder bauen ohne Sandbox. Deshalb wird der Netzwerktest dort tatsächlich ausgeführt und schlägt fehl.

Die Fehler sind unter anderem in den Hydra-Builds 352451393 (07.11.) und 351777699 (31.10.) aufgetreten. Der letzte bekannte erfolgreiche Build war 349517834 vom 17.10.
Vier Pakete hängen von diesem Paket ab (acht Hydra-Jobs über `perlPackages` und `perl5Packages`): Catmandu, CSS-Inliner, Net-Amazon-S3 und Selenium-Remote-Driver.

**Änderung**
In `preCheck` wird `NO_NETWORK_TESTING=1` gesetzt.
Das ist die vom Test selbst vorgesehene Umgebungsvariable, um netzwerkabhängige Tests zu überspringen (siehe `skip_all` in `t/06-network-fallback.t`).
Ein vergleichbarer Ansatz wird bereits in `perl-packages.nix` für LWP verwendet.
Damit bleibt das effektive Testverhalten unverändert: Unter Linux wird der Test ohnehin bereits übersprungen, während er auf Darwin nun ebenfalls zuverlässig übersprungen wird.

**Tests**
Auf aarch64-darwin getestet:

* Der Netzwerktest wird übersprungen.
* Die Testsuite läuft erfolgreich durch.
* Catmandu baut erfolgreich.
* CSS-Inliner baut erfolgreich.
* Net-Amazon-S3 baut erfolgreich.
* Selenium-Remote-Driver baut erfolgreich.

Linux wurde nicht getestet.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591139
base-commit: 4284f54e11168ae5df7348de57087b10102051df
