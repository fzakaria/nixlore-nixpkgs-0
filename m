From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] system-config-printer: refactor to by-name, switch to finalAttrs
Date: Tue, 07 Jul 2026 22:29:31 +0000
Message-ID: <539397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539397
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging of `system-config-printer` in Nixpkgs. The package has been moved to the new by-name directory structure, and the packaging has been modernized and cleaned up. The most important changes are:

**Migration and Refactoring:**
* Renamed and moved the package definition from `pkgs/tools/misc/system-config-printer/default.nix` to `pkgs/by-name/sy/system-config-printer/package.nix`, aligning with the by-name directory structure.
* Refactored the derivation to use the lambda-style argument (`stdenv.mkDerivation (finalAttrs: { ... })`), enabled `strictDeps`, and added `__structuredAttrs` for improved maintainability. [[1]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L33-R50) [[2]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L148-R155)

**Dependency and Source Handling:**
* Changed the dependency from `libxml2` to `libxml2Python` and set `libxml2 = libxml2Python` in the derivation for clarity and correctness. [[1]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L12-R12) [[2]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L33-R50)
* Updated the GitHub fetcher to use `tag` and `hash` instead of `rev` and `sha256`, and made minor improvements to patch fetching by using `hash` instead of `sha256`. [[1]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L33-R50) [[2]](diffhunk://#diff-f69e217667d7c7d45c9283947bec07395a7c561b59702f5e3e9a812fe8e46973L56-R63)

**Top-level Package Set:**
* Removed the old `system-config-printer` entry from `pkgs/top-level/all-packages.nix` as it is now handled by the by-name package set.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539397
base-commit: 1d476e50e0bbc6972149f11896d2343ae0b215b0
