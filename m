From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mozart2{,-binary}: migrate to by-name, use strictDeps and structuredAttrs, use finalAttrs
Date: Sun, 19 Jul 2026 15:29:31 +0000
Message-ID: <543526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543526
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the Mozart/Oz language packages in the Nixpkgs repository. The main changes include moving and updating the `mozart2` source build and binary packages to the `pkgs/by-name/mo` directory, improving dependency handling, and cleaning up old file references.

**Mozart2 package reorganization and updates:**

* Moved and renamed the `mozart2` source package from `pkgs/development/compilers/mozart/default.nix` to `pkgs/by-name/mo/mozart2/package.nix`, updating dependencies (switching to `emacs-nox` and `jre8_headless`), hashes, and adopting a more structured derivation style. [[1]](diffhunk://#diff-a01a542670ea3472dbc4814f3f714db23a9ba891c70dd4fd96cb77b24ee5d277L11-R39) [[2]](diffhunk://#diff-a01a542670ea3472dbc4814f3f714db23a9ba891c70dd4fd96cb77b24ee5d277R57) [[3]](diffhunk://#diff-a01a542670ea3472dbc4814f3f714db23a9ba891c70dd4fd96cb77b24ee5d277L73) [[4]](diffhunk://#diff-a01a542670ea3472dbc4814f3f714db23a9ba891c70dd4fd96cb77b24ee5d277L102-R105)
* Moved the binary package from `pkgs/development/compilers/mozart/binary.nix` to `pkgs/by-name/mo/mozart-binary/package.nix`, updating its implementation and removing the old file. [[1]](diffhunk://#diff-9e615111bd7116cd8bb49e9e906297e2dca014d43fbdb8705716547d2779814aR1-R92) [[2]](diffhunk://#diff-9c03f38c7c51a1c3f9fead126d2952a32010e53fb0b4762d4db66573097122c2L1-L89)

**Top-level package list cleanup:**

* Removed old references to `mozart2` and `mozart2-binary` from `pkgs/top-level/all-packages.nix`, as these are now handled via the new location and naming.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543526
base-commit: 98cbe903455ea07e3b2041f38fc658e3df0b5d57
