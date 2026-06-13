From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] {kbfs,keybase{,-gui}}: migrate to by-name, use finalAttrs, strictDeps and structuredAttrs
Date: Sat, 13 Jun 2026 14:34:23 +0000
Message-ID: <531385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531385
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and modernizes the packaging for Keybase and Keybase GUI in the Nixpkgs repository. The packages have been moved to the `by-name` directory, and their derivations have been updated to use the newer function argument style and stricter dependency handling. Additionally, references in the top-level package list have been cleaned up.

**Keybase and Keybase GUI package modernization:**

* Migrated `keybase` and `keybase-gui` packages from `pkgs/tools/security/keybase/` to the `pkgs/by-name/ke/` directory, renaming their files accordingly. [[1]](diffhunk://#diff-9d63e409c19f6578e4c5eb7bb7a63edef7ae0e872ce8743ae253459f7187e731L9-R9) [[2]](diffhunk://#diff-4caae09580f5a573c612d4f15667e33fb11e4ed3313c15bf88ebc0710c621435L47-R60)
* Updated both packages to use the new function argument style (`finalAttrs`), enabled `strictDeps`, and set `structuredAttrs`/`__structuredAttrs` for better build hygiene and attribute handling. [[1]](diffhunk://#diff-9d63e409c19f6578e4c5eb7bb7a63edef7ae0e872ce8743ae253459f7187e731L9-R9) [[2]](diffhunk://#diff-9d63e409c19f6578e4c5eb7bb7a63edef7ae0e872ce8743ae253459f7187e731L24-R31) [[3]](diffhunk://#diff-4caae09580f5a573c612d4f15667e33fb11e4ed3313c15bf88ebc0710c621435L47-R60)
* Improved URL and tag handling in the Keybase package to use `finalAttrs.version` for consistency and maintainability.

**Top-level package list cleanup:**

* Removed old references to `keybase`, `keybase-gui`, and `kbfs` from `pkgs/top-level/all-packages.nix`, reflecting their migration and de-duplication in the package set.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531385
base-commit: 69ca2be16113ef4c16a662ff42b97f376d2b034f
