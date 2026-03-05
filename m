From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mangohud: migrate to by-name
Date: Thu, 05 Mar 2026 20:55:53 +0000
Message-ID: <496987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496987
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging for `mangohud` by moving its package definition to a new location and refactoring how some dependencies are handled. The main changes focus on improving maintainability and aligning dependency injection with current best practices.

Dependency handling improvements:
* Replaced direct dependency injection of `libXNVCtrl` and `mangohud32` with usage of `linuxPackages` and `pkgsi686Linux`, respectively, in the `mangohud` package definition (`package.nix`)

* Updated the way `nvidiaSupport` is determined to reference `linuxPackages.nvidia_x11.settings.libXNVCtrl` instead of a direct package argument (`package.nix`).

Package organization:
* Moved the `mangohud` package definition from `pkgs/tools/graphics/mangohud/default.nix` to `pkgs/by-name/ma/mangohud/package.nix` for improved package organization

Top-level package cleanup:
* Removed redundant explicit arguments for `libXNVCtrl` and `mangohud32` in the top-level `all-packages.nix`, as these are now handled internally by the package definition.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496987
base-commit: 83009945357cad5ff78c9a78a904217092973ece
