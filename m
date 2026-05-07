From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] hepmc3,pythia: migrate to by-name, modernize derivation
Date: Thu, 07 May 2026 22:13:52 +0000
Message-ID: <517825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517825
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `hepmc3` and `pythia` libraries in Nixpkgs, improving maintainability and flexibility. The main changes include moving and updating the package files, improving Python integration for `hepmc3`, and simplifying the top-level package definitions.

**Refactoring and File Structure:**
- Renamed and moved `hepmc3` and `pythia` package files to the `pkgs/by-name` directory for better organization.

**Python Integration Improvements (`hepmc3`):**
- Replaced the fixed `python` argument with an optional `enablePython` flag and a configurable `python3` argument, allowing more flexible builds with or without Python support. Added assertions to ensure correctness.
- Updated CMake flags and build inputs to use the new Python integration logic, ensuring that Python-related build steps only occur when enabled.

**Code Modernization and Consistency:**
- Refactored derivations to use the `stdenv.mkDerivation (finalAttrs: { ... })` style for better consistency and future-proofing.

- Updated string interpolation to use `finalAttrs.version` for improved clarity and maintainability.

**Top-level Package Simplification:**
- Removed the old `hepmc3` and `pythia` definitions from `all-packages.nix`, as they are now handled through the new structure and do not require explicit top-level entries.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517825
base-commit: f6a7dbfe794261ddf20b7ef8ef56942f7676bfcc
