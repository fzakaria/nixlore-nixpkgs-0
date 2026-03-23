From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gpg-tui: migrate to by-name, refactor
Date: Mon, 23 Mar 2026 13:37:05 +0000
Message-ID: <502645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502645
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `gpg-tui` by moving its Nix expression to the by-name package set and updating its build configuration for improved maintainability and Darwin compatibility. The changes also update how dependencies are handled and remove the old package reference from the top-level package list.

**Package relocation and refactoring:**

* Renamed and moved the `gpg-tui` package definition from `pkgs/tools/security/gpg-tui/default.nix` to `pkgs/by-name/gp/gpg-tui/package.nix`, adopting the by-name package convention and updating the build expression to use the more modern `finalAttrs` style.

**Dependency and platform handling improvements:**

* Replaced direct references to `libiconv` and `libresolv` with `darwin.libiconv` and `darwin.libresolv` for better platform-specific dependency management, and updated the `src` and `changelog` fields to use the correct attributes.

**Top-level package set cleanup:**

* Removed the old `gpg-tui` package entry from `pkgs/top-level/all-packages.nix`, as it is now managed in the by-name package set.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502645
base-commit: 22493e6033d6325ce5dbf26424de2b86ca826c64
