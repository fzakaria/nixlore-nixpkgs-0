From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cvc3: migrate to by-name, modernize
Date: Fri, 20 Feb 2026 23:00:47 +0000
Message-ID: <492609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492609
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for `cvc3` by moving its definition to a new location, updating its build environment, and simplifying its inclusion in the top-level package list. The changes focus on improving maintainability and ensuring correct build configuration.

Package definition refactor:

* The `cvc3` package definition was moved from `pkgs/applications/science/logic/cvc3/default.nix` to `pkgs/by-name/cv/cvc3/package.nix`, aligning with the new package organization structure.

Build environment and configuration improvements:

* Switched from `stdenv` to `gccStdenv` for the build environment and updated references throughout the package definition to use `gccStdenv`.
* Modified the GMP dependency to use `lib.overrideDerivation` with `dontDisableStatic = true`, ensuring static libraries are not disabled and updating all related references in build inputs and configuration flags.

Simplification of top-level package inclusion:

* Removed the explicit `cvc3` package definition from `pkgs/top-level/all-packages.nix`, as its configuration is now handled within the new package file.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492609
base-commit: 2e642b6926edfdee3d21a9f62e987bc263ee8108
