From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tinc{,_pre}: migrate to by-name, modernize derivation
Date: Sat, 30 May 2026 13:46:51 +0000
Message-ID: <525959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525959
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for `tinc` and `tinc_pre` by moving their package definitions to the `by-name` directory, modernizing their `mkDerivation` usage, and updating some minor implementation details. The changes improve maintainability and consistency with current Nixpkgs practices.

**Package refactoring and modernization:**

* Moved `tinc` and `tinc_pre` package definitions from `pkgs/tools/networking/tinc/` to `pkgs/by-name/ti/`, and updated references accordingly.

* Updated `stdenv.mkDerivation` usage from the old `rec` style to the newer `(finalAttrs: { ... })` lambda form in both `package.nix` files.

* Replaced hardcoded attribute references (e.g., `version`) with `finalAttrs.version` for improved clarity and correctness in both `tinc` and `tinc_pre`.

* Updated the `src` attribute in `tinc_pre` to use `tag` instead of `rev` for clarity, matching upstream conventions.
* Removed the old package entries for `tinc` and `tinc_pre` from `pkgs/top-level/all-packages.nix`, as their inclusion is now handled by the new directory structure.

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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/525959
base-commit: 823743f27a46d831677286320b360b331a61544c
