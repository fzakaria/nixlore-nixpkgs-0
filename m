From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librespot: migrate to by-name, modernize derivation
Date: Fri, 06 Mar 2026 16:47:19 +0000
Message-ID: <497265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497265
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the `librespot` package definition to improve maintainability and integration with the Nixpkgs package set. The main change is moving the package to the `by-name` directory and updating its build logic to use more standardized patterns for platform and configuration handling.

Key changes include:

**Refactoring and Standardization:**
* Moved the `librespot` package from `pkgs/applications/audio/librespot/default.nix` to `pkgs/by-name/li/librespot/package.nix` and updated its implementation to use `rustPackages` instead of the older `rustPlatform`, aligning with current Nixpkgs best practices.

**Platform and Configuration Handling:**
* Replaced explicit `withALSA`, `withPulseAudio`, and `withPortAudio` parameters with logic that automatically sets these flags based on the build platform and the `config` attribute, making the package easier to use and less error-prone.
* Updated the use of the `bindgenHook` to reference it from `rustPackages.rustPlatform` for consistency on Darwin platforms.

**Top-level Package Set Cleanup:**
* Removed the old `librespot` package definition from `pkgs/top-level/all-packages.nix`, as it is now handled through the new structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/497265
base-commit: cb83e7058f8640ec0e14845d1bfe02615337e766
