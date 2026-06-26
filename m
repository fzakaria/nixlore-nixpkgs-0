From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.avante-nvim: 0.0.27-unstable-2026-03-11 -> release-v0.1
Date: Fri, 26 Jun 2026 17:42:19 +0000
Message-ID: <535751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535751
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

Bumps `vimPlugins.avante-nvim` from `0.0.27-unstable-2026-03-11` to `release-v0.1` (rev `2033b42`). Prompt tested on a clean neovim wrapper. 

- [release](https://github.com/yetone/avante.nvim/releases/tag/release-v0.1)
- [changelog](https://github.com/yetone/avante.nvim/compare/v0.1.2...release-v0.1)

#### Nixpkgs Packaging Changes
* **Removed legacy OpenSSL patch:** Dropped obsolete `substituteInPlace` cryptography monkey-patch from `overrides.nix`.
* **Fixed C-module runtime discovery:** Moved compiled Rust shared objects (`avante_repo_map`, `avante_templates`, `avante_tokenizers`, etc.) directly to `$out/lua/`. Placing them in the standard Lua runtime path ensures Neovim's native `package.cpath` locates them immediately upon boot.
* **Resolved initialization race condition:** Mapping `.so` binaries directly to `/lua` fixes an upstream timing bug where `path.lua` failed `P.available()` checks before its internal 1-second fallback timer fired.
* **Derivation hygiene:** Replaced top-level `pkgs` pass-through anti-pattern with an explicit `perl` native build input.

---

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

cc @ttrei @aarnphm @jackcres

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535751
base-commit: ff677dc84022c4f440226d9e3a25101cab359be3
