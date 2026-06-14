From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] irrlicht: migrate to by-name, use finalAttrs, strictDeps, structuredAttrs
Date: Sun, 14 Jun 2026 16:07:39 +0000
Message-ID: <531705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531705
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `irrlicht` to use the new by-name package layout, improves maintainability, and splits platform-specific logic for Linux and macOS. The changes remove duplicated code, migrate files, and update references to match the new structure.

**Migration to by-name package layout:**

- Moved `irrlicht` package from `pkgs/development/libraries/irrlicht` to `pkgs/by-name/ir/irrlicht` and updated file structure accordingly. [[1]](diffhunk://#diff-aee9274b8673c5d5d14489329a975acffdfa0898b6c2ca2449d9e77bbf29098cL4-R25) [[2]](diffhunk://#diff-aee9274b8673c5d5d14489329a975acffdfa0898b6c2ca2449d9e77bbf29098cL48-R48) [[3]](diffhunk://#diff-4471f65245042e42b5f5421aaa81de48be203cd1df77c7a2de38237e86f40581R1-R75)

**Code deduplication and simplification:**

- Removed `common.nix` and the old default package definition, consolidating version and source definitions directly into `package.nix`. [[1]](diffhunk://#diff-3c5082d33064dac4cca88232821fe033fd7df23d139e5dfeee0d523eb2763082L1-L11) [[2]](diffhunk://#diff-4be48c44fcc9d033b5ac9680777ebe066aefb7b32d2f2bbb160f1a707be95ff9L1-L63)
- Platform-specific logic is now handled in `package.nix`, calling a separate `mac.nix` for macOS and using a streamlined derivation for Linux.

**Nixpkgs integration updates:**

- Removed the old conditional inclusion of `irrlicht` from `all-packages.nix`, as the new by-name layout handles package discovery.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531705
base-commit: c33f0a7f62343c7bd4904c2e85640230b830bbf4
