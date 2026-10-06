From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] mozc: replace UT merger and update dictionaries
Date: Tue, 06 Oct 2026 05:08:46 +0000
Message-ID: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mozc dictionaries and cleans up some related code.

(Some parts have been updated in further commits)
 - ~~Replace merge-ut-dictionaries with a local, attributed Python helper using pinned, Nix-provided inputs instead of downloading data during the merge.~~ merge-ut-dictionaries is now a script to produce the combined dictionary file.
 - ~~Package the helper with writers.writePython3, retaining its default flake8 checks.~~
 - ~~Include the complete Apache-2.0 license in merge-dictionaries.LICENSE, alongside the helper’s existing upstream credit and modification notice.~~
 - ~~Remove the standalone merger package and add its removal alias.~~
 - Update all eight mozcdic-ut-* packages and adapt installation to upstream’s .txt.bz2 format.
 - Remove empty hydraPlatforms exclusions from the dictionaries, jawiki-all-titles-in-ns0, and jp-zip-codes, enabling Hydra/CI evaluation.
 - Preserve legacy archive support during the package-by-package migration, then remove it in the final commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570751
base-commit: 0b83a277e00cf826aacadca760d7b868dba1096a
