From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] fcitx5{,-bamboo,-anthy,-chewing,-m17n,-gtk,-hangul,-rime,-table-{extra,other}}: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:50 +0000
Message-ID: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes the packaging of the `fcitx5-lua` input method module and updates how its Lua dependency is specified. The most notable change is moving the `fcitx5-lua` package to a new location and standardizing its use of the `lua5_3` dependency.

Package reorganization and dependency update:

* Moved the `fcitx5-lua` package from `pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix` to `pkgs/by-name/fc/fcitx5-lua/package.nix` and updated its dependency to use `lua5_3` explicitly instead of a generic `lua` variable.

Cleanup in package listing:

* Removed the old reference to `fcitx5-lua` from `pkgs/top-level/all-packages.nix`, as well as several other `fcitx5-*` input method packages, likely as part of a broader reorganization or migration.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511568
base-commit: 57cef49accb17969c82582fe8bc83a69bf6e50be
