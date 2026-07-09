From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hh-suite: use finalAttrs, strictDeps, and structuredAttrs, migrate to by-name
Date: Thu, 09 Jul 2026 20:24:01 +0000
Message-ID: <540101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540101
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `hh-suite` by moving and updating its Nix expression to improve maintainability and compatibility with the current Nixpkgs structure. The most important changes are:

**Package refactoring and migration:**

* Moved the `hh-suite` package from `pkgs/applications/science/biology/hh-suite/default.nix` to the new location `pkgs/by-name/hh/hh-suite/package.nix`, following the by-name package organization.

**Build system and dependency updates:**

* Replaced the `openmp` dependency with `llvmPackages.openmp` in `buildInputs`, ensuring compatibility with Clang builds and improving dependency handling.
* Updated the package derivation to use the `tag` attribute instead of `rev` when fetching the source, and added `strictDeps` and `__structuredAttrs` for better derivation structure and reproducibility.

**Top-level package set cleanup:**

* Removed the old `hh-suite` entry from `pkgs/top-level/all-packages.nix`, as the new package location will be picked up automatically.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/540101
base-commit: 192b1948fb052fc5a8fe7598472a44b0e5b87382
