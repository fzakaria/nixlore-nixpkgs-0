From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcfm: migrate to by-name, modernize, fix cmake error
Date: Mon, 16 Feb 2026 19:48:37 +0000
Message-ID: <491127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491127
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for the `mcfm` scientific software in Nixpkgs. The main change is moving and modernizing the package definition to the new `pkgs/by-name` directory, while also updating how dependencies and the build environment are handled.

**Packaging and Build Improvements:**

* Moved the `MCFM` package from `pkgs/applications/science/physics/MCFM/default.nix` to the new location `pkgs/by-name/mc/mcfm/package.nix` and updated it to use the new-style function argument pattern.
* Switched from using `stdenv` to `gccStdenv` for the build environment, ensuring better compatibility with Fortran and C/C++ code.
* Updated the handling of the `lhapdf` dependency to override its `stdenv` and disable Python support for a leaner build.
* Improved patching in the build phase by using `--replace-fail` in `substituteInPlace` and updating the required CMake version in a bundled dependency.

**Repository Maintenance:**

* Removed the old-style `mcfm` package definition from `pkgs/top-level/all-packages.nix` in favor of the new location and style.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491127
base-commit: b29133b14884fa6095be5b2686e39e6805f99e5b
