From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yquake2{,-ctf,-ground-zero,-the-reckoning,-all-games}: migrate to by-name, refactor
Date: Thu, 25 Jun 2026 22:45:05 +0000
Message-ID: <535417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535417
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of Yamagi Quake II (`yquake2`) and its official add-on games for Nixpkgs. The previous monolithic packaging approach in `pkgs/games/quake2/yquake2` is replaced with modular, per-package definitions under `pkgs/by-name/yq/`. Each add-on game and the main client now has its own package, improving maintainability and clarity. The old shared wrapper and game definitions are removed, and the new structure provides a clearer separation between the main engine and each add-on.

The most important changes are:

**Migration to Modular Packaging:**
* Added new, separate package definitions for `yquake2`, `yquake2-ctf`, `yquake2-ground-zero`, `yquake2-the-reckoning`, and `yquake2-all-games` under `pkgs/by-name/yq/`, each with its own `package.nix` file. This replaces the previous monolithic and wrapper-based approach, making each package self-contained and easier to maintain. [[1]](diffhunk://#diff-370d5c2d190c638d4e56a71fe2e29508b7e39a8a44c4177b06c74c64c19db203R1-R85) [[2]](diffhunk://#diff-5e3b0076ea49544f2fcbb237a151fdf895fcf54efb177f737a4c0da59a5b572dR1-R107) [[3]](diffhunk://#diff-38bf626919f98620ec6acbb3ea20b75b59175552a8a0fcf873d280c43f058215R1-R107) [[4]](diffhunk://#diff-1df990c4197da88b5588e097aa29d693c364421a572f55e8318fbc92a4dd093bR1-R107) [[5]](diffhunk://#diff-ac4efa1e4627deb4e3390b4b5f32c6166cfd96e7b6de56d406e36bc25fe152b3R1-R132)

**Removal of Old Packaging Implementation:**
* Removed the old `yquake2` packaging, including the shared `default.nix`, `games.nix`, and `wrapper.nix` files, which previously handled all games and wrappers in a single location. [[1]](diffhunk://#diff-b3acf2e63dbae506ed89db08d407c8e3013d16ae2040503509050d083d323090L1-L131) [[2]](diffhunk://#diff-2454b7f2cf49534e154becfa3e0d2e3016d4d07e774e2347230895ec463cb9f0L1-L74) [[3]](diffhunk://#diff-ed1c635b6151bcf04d5aaf3e18f0ee0d68f4cb004ae8e33865d571bc267fe5e6L1-L68)

**Top-level Package Registration:**
* The old top-level registration for `yquake2` and its add-ons in `all-packages.nix` is removed, as the new packages are now registered via the by-name mechanism.

This refactor brings the packaging in line with Nixpkgs best practices, making it easier to update, extend, and maintain the Yamagi Quake II ecosystem.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535417
base-commit: d37741a3dfa55ebe1085ecbbb180d1c751d29769
