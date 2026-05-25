From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] klayout: migrate to by-name, switch to tag
Date: Mon, 25 May 2026 16:02:23 +0000
Message-ID: <524077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524077
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the `klayout` package to use Qt6 instead of Qt5 and moves its package definition to a new location under `pkgs/by-name/kl/klayout/package.nix`. The update modernizes the dependencies and aligns the package structure with current conventions.

**Migration to Qt6 and dependency updates:**

* Replaced all Qt5 dependencies (`qtbase`, `qtmultimedia`, `qtsvg`, `qttools`, `qt5compat`, `wrapQtAppsHook`, `qmake`) with their Qt6 equivalents from `qt6Packages` in both `nativeBuildInputs` and `buildInputs` in `package.nix`.

**Package definition improvements:**

* Changed the fetch method in `package.nix` from using `rev` to `tag` for fetching the correct version from GitHub.

**Repository structure changes:**

* Moved the package definition from `pkgs/applications/misc/klayout/default.nix` to `pkgs/by-name/kl/klayout/package.nix` for better organization.

**Top-level package changes:**

* Removed the old `klayout` reference from `all-packages.nix`, likely to be replaced with the new location and updated build process.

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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524077
base-commit: cd1567723242b1815ee2c85d4653891708b43b6a
