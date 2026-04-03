From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firebird-emu: migrate to by-name, switch from rev to tag
Date: Fri, 03 Apr 2026 13:17:45 +0000
Message-ID: <506305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506305
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes the packaging of the `firebird-emu` emulator by moving its Nix expression to a new location and updating its dependencies to use the `libsForQt5` set. This change modernizes and standardizes how Qt5 dependencies are referenced, making future maintenance easier.

Key changes:

**Package Reorganization:**
* Moved the `firebird-emu` package definition from `pkgs/applications/emulators/firebird-emu/default.nix` to `pkgs/by-name/fi/firebird-emu/package.nix`, following the new package naming and organization convention.

**Dependency Updates:**
* Updated all Qt5-related dependencies to use the `libsForQt5` set (e.g., `libsForQt5.qmake`, `libsForQt5.qtbase`, etc.), which is the preferred way to reference Qt5 libraries in Nixpkgs.

**Build Improvements:**
* Changed the source attribute from `rev` to `tag` in the `fetchFromGitHub` call, which is more accurate for versioned releases.

**Top-level Package Reference:**
* Removed the old reference to `firebird-emu` in `all-packages.nix`, as the package is now organized under the new naming convention and will be picked up differently.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506305
base-commit: 5c6966bdd57fe30e8d7c9db0290543700969bcff
