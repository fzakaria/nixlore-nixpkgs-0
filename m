From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sail-riscv: migrate to by-name, modernize derivation
Date: Fri, 06 Feb 2026 15:31:57 +0000
Message-ID: <487654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487654
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes the `sail-riscv` package in the Nixpkgs repository and updates its dependencies and packaging approach. The main changes include moving the package to a new location, updating its dependency handling to use `ocamlPackages.sail`, and refactoring the packaging code to modern standards.

**Package relocation and refactoring:**

* Moved the `sail-riscv` package from `pkgs/applications/virtualization/sail-riscv/default.nix` to `pkgs/by-name/sa/sail-riscv/package.nix`, aligning with the new by-name directory structure.
* Refactored the package definition to use the `finalAttrs` argument style in `stdenv.mkDerivation` for improved maintainability and consistency.

**Dependency and build improvements:**

* Updated the dependency from `sail` to `ocamlPackages.sail`, and adjusted the input handling to use `ocamlPackages` directly, ensuring more robust dependency management.

* Changed the source fetch method to use the `tag` attribute instead of `rev`, improving clarity and correctness in version referencing.

**Repository-wide updates:**

* Removed the old `sail-riscv` package entry from `pkgs/top-level/all-packages.nix`, as the package is now managed in the new location and format.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487654
base-commit: 698760f66a43d2616a4d2165d62876ff5f801d7e
