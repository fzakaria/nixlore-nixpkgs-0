From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] (ghidra|ghidra-bin): 12.1.4 -> 12.2; ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31; ghidra-extensions.kaiju: 260309 -> 261023; ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Sat, 24 Oct 2026 06:40:13 +0000
Message-ID: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/NationalSecurityAgency/ghidra/compare/Ghidra_12.1.4_build...Ghidra_12.2_build
* changelog: https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build
* `ghidra`|`ghidra-bin`: use min requirement of jdk25 and gradle 9+
* `ghidra`: patches updated for 12.2, decided to use latest protobuf-gradle-plugin, `0.10.0`, since `0.8.10` did not work with gradle 9+
* `ghidra`: update deps.json using `$(nix build .#ghidra.mitmCache.updateScript)`
* `ghidra`: explicitly define `UTF-8` character set via `LC_ALL` and `LC_LANG` env vars to allow java to resolve special characters in file names: ``` java.nio.file.InvalidPathException: Malformed input or input contains unmappable characters: org/jgrapht/alg/linkprediction/SørensenIndexLinkPrediction.class ```
* `ghidra`: remove `meta.broken` attribute

Resolves: #577769
Resolves: #567656
Resolves: #566437

---

ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31

* changelog: https://github.com/al3xtjames/ghidra-firmware-utils/releases/tag/2026.08.31
* diff: https://github.com/al3xtjames/ghidra-firmware-utils/compare/2026.01.14...2026.08.31

Supersedes: #558705

---

ghidra-extensions.kaiju: 260309 -> 261023

* changelog: https://github.com/CERTCC/kaiju/releases/tag/261023
* diff: https://github.com/CERTCC/kaiju/compare/260309...261023

Supersedes: #568853

---

ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11

* changelog: https://github.com/antoniovazquezblanco/GhidraFindcrypt/releases/tag/v3.1.11
* https://github.com/antoniovazquezblanco/GhidraFindcrypt/compare/v3.1.10...v3.1.11

Supersedes: #579070

---

Note: tested locally on `aarch64-darwin` machine, works using both `nix run .#ghidra` or the packaged `Ghidra.app`:

https://github.com/user-attachments/assets/5c7b3203-1ee1-4152-b490-b9533fa1e8c9

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578183
base-commit: ea75c9690d35d65b728cb238ae1f022cea1d1d5c
