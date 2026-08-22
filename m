From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iortcw{,-sp}: migrate to by-name, use strictDeps and structuredAttrs
Date: Sat, 22 Aug 2026 13:41:15 +0000
Message-ID: <555400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555400
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `iortcw` (Return to Castle Wolfenstein game engine) package to use the `iortcw_sp` package as a base, and makes related improvements to package structure and metadata handling.

**Packaging refactor:**

* The `iortcw` package now uses `iortcw_sp` (previously defined in `sp.nix`, now renamed to `iortcw_sp/package.nix`) as its base, streamlining the build and inheritance of attributes such as `version` and `meta`. (`pkgs/by-name/io/iortcw/package.nix`, `pkgs/by-name/io/iortcw_sp/package.nix`) [[1]](diffhunk://#diff-d84dcad58a63ccd97f70851d844dfe1adca4aa6f1cae37ee7f8e83c170066de9L3-R17) [[2]](diffhunk://#diff-d84dcad58a63ccd97f70851d844dfe1adca4aa6f1cae37ee7f8e83c170066de9L33-R32)
* The `iortcw_sp` package is no longer referenced in `all-packages.nix`, indicating it is now only used internally by `iortcw`. (`pkgs/top-level/all-packages.nix`)

**Build improvements:**

* Added `strictDeps = true` and `__structuredAttrs = true` to `iortcw_sp` to improve build reliability and Nix attribute structure. (`pkgs/by-name/io/iortcw_sp/package.nix`)

These changes simplify maintenance and improve the robustness of the `iortcw` packaging.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555400
base-commit: 9a46455f990d64dfc1562948d21c71036a3b1003
