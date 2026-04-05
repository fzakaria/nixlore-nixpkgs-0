From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hdf5,hdf5-{cpp,fortran-mpi,fortran,mpi,threadsafe}: migrate to by-name
Date: Sun, 05 Apr 2026 19:25:05 +0000
Message-ID: <507039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507039
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request restructures the packaging of HDF5 and its variants by moving and modularizing the package definitions. The main `hdf5` package is now located under `pkgs/by-name/hd/hdf5`, and each HDF5 variant (e.g., MPI, Fortran, C++ support) gets its own package file. This change also removes the previous hardcoded variant definitions from `all-packages.nix`, making the setup more maintainable and modular.

**HDF5 package modularization and refactoring:**

* Moved the main `hdf5` package from `pkgs/tools/misc/hdf5/default.nix` to `pkgs/by-name/hd/hdf5/package.nix` and updated its arguments, renaming `fortran` to `gfortran` for clarity.
* Created new package files for each HDF5 variant: `hdf5-cpp`, `hdf5-fortran`, `hdf5-fortran-mpi`, `hdf5-mpi`, and `hdf5-threadsafe`, each using the `hdf5.override` mechanism for configuration.

**Central package list cleanup:**

* Removed all previous HDF5 variant definitions from `pkgs/top-level/all-packages.nix`, reflecting the new modular structure.

**Internal consistency and code clarity:**

* Updated the internal reference from `fortran` to `gfortran` and set `fortran = gfortran` for clearer dependency management in the main package.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507039
base-commit: 25694b9afffee9fda898ac9e107c218388061882
