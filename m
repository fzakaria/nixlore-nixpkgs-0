From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mitmproxy-macos: fix hash for 0.12.16
Date: Sat, 21 Nov 2026 05:04:37 +0000
Message-ID: <591156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591156
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`mitmproxy-macos` takes its version directly from `mitmproxy-rs`:
`inherit (mitmproxy-rs) version;`
The comment in the package already points out that the wheel hash also has to be adjusted when the version changes.

With the update of `mitmproxy-rs` from 0.12.15 to 0.12.16 (commit `ac8a62a6`, Nov 19), however, the hash of the corresponding wheel was not updated. As a result, the build fails with a hash mismatch.

## Change

Update the hash for the wheel `mitmproxy_macos-0.12.16-py3-none-any.whl`.
I verified the new hash against the SHA-256 given by the PyPI JSON API.

## Tests

Built successfully:

* `mitmproxy`
* `mitmproxy-rs`
* `mitmproxy-macos` (Python 3.13)
* `mitmproxy-macos` (Python 3.14)

## Impact

On Darwin, the failing builds block, among others, `mitmproxy`, `mitmproxy-rs` and `mitmproxy-macos` for Python 3.13 and 3.14.
Example: Hydra build [354329394](https://hydra.nixos.org/build/354329394).

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**
`mitmproxy-macos` übernimmt seine Version direkt von `mitmproxy-rs`:
`inherit (mitmproxy-rs) version;`
Der Kommentar im Paket weist bereits darauf hin, dass bei Versionsänderungen auch der Wheel-Hash angepasst werden muss.
Mit dem Update von `mitmproxy-rs` von 0.12.15 auf 0.12.16 (Commit `ac8a62a6`, 19.11.) wurde der Hash des zugehörigen Wheels jedoch nicht aktualisiert. Dadurch schlägt der Build mit einem Hash-Mismatch fehl.

**Änderung**
Den Hash für das Wheel `mitmproxy_macos-0.12.16-py3-none-any.whl` aktualisieren.
Den neuen Hash habe ich anhand der SHA-256-Angabe aus der PyPI-JSON-API überprüft.

**Tests**
Erfolgreich gebaut:

* `mitmproxy`
* `mitmproxy-rs`
* `mitmproxy-macos` (Python 3.13)
* `mitmproxy-macos` (Python 3.14)

**Auswirkungen**
Die fehlerhaften Builds blockieren auf Darwin unter anderem `mitmproxy`, `mitmproxy-rs` und `mitmproxy-macos` für Python 3.13 und 3.14.
Beispiel: Hydra-Build 354329394.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591156
base-commit: 912966d6fcce61fdd1352b67813a153fb5e5baf7
