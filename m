From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] renode: fix update scripts, bump packages
Date: Tue, 31 Mar 2026 18:46:28 +0000
Message-ID: <505421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505421
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Both `renode` and `renode-unstable` have been failing to auto-update via r-ryantm bot for a while.

 `renode`: `nix-update-script` only bumped the version string but not the rev (a raw commit hash), causing build failures. Replaced with a custom `update.sh` that resolves the release tag to its commit SHA via `git ls-remote` and regenerates deps.json.

  `renode-unstable`: Uses `overrideAttrs` on `renode`, which causes `builtins.unsafeGetAttrPos` to resolve attributes to `renode/package.nix` instead of `renode-unstable/package.nix`. This broke both `update-source-version` (wrong file) and `fetch-deps` (wrote `deps.json` to the wrong package). Replaced with a custom `update.sh` that edits its own `package.nix` directly and regenerates its own `deps.json`. Also gave `renode-unstable` its own `deps.json` to decouple NuGet dependencies from stable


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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505421
base-commit: 63c9c824aab81c3d077e42d29c6175cea44c2b02
