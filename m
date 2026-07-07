From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nwchem: migrate to by-name, use strictDeps and structuredAttrs
Date: Tue, 07 Jul 2026 23:37:41 +0000
Message-ID: <539409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539409
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request migrates the `nwchem` package to the new by-name package layout, updates its dependencies to use ILP64 variants of BLAS, LAPACK, and SCALAPACK, and modernizes the package expression for improved maintainability and correctness. The most important changes are listed below.

**Migration and Refactoring:**

* Renamed and moved the `nwchem` package definition from `pkgs/applications/science/chemistry/nwchem/default.nix` to `pkgs/by-name/nw/nwchem/package.nix`, aligning with the by-name package structure.

* Refactored the package expression to use the newer `stdenv.mkDerivation (finalAttrs: { ... })` style, added `strictDeps = true`, and enabled structured attributes for better Nix evaluation and maintainability. [[1]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790L51-R65) [[2]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790L239-R245)

**Dependency Updates:**

* Switched all BLAS, LAPACK, and SCALAPACK dependencies and related environment variables to use their ILP64 variants (`blas-ilp64`, `lapack-ilp64`, `scalapack-ilp64`), ensuring 64-bit integer support throughout the build and runtime. Updated all references and assertions accordingly. [[1]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790L13-R27) [[2]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790R79-R87) [[3]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790L137-R148) [[4]](diffhunk://#diff-602bc02680a396a28735b5201a40773f9e07dab03d3dd6f938a5b28047a3c790L169-R175)

**Nixpkgs Integration:**

* Removed the old `nwchem` entry from `pkgs/top-level/all-packages.nix` as part of the migration to the by-name package set.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539409
base-commit: f2bd622144546828f2327a578765da7d10c7c64f
