From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: rename to cursor
Date: Sun, 19 Jul 2026 21:13:40 +0000
Message-ID: <543625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543625
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Rename the `code-cursor` attribute to `cursor` so the Nixpkgs attribute matches upstream branding and the existing `pname` / `mainProgram` (`cursor`), per [pkgs/README.md § Package naming](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).

This is a normal Nixpkgs package rename PR (not a NixOS/rfcs RFC). Per the [NixOS RFC process](https://github.com/NixOS/rfcs/blob/master/README.md), adding/updating/removing packages does not require an RFC.

Mechanics follow the same pattern as #522168 (`antigravity` → `antigravity-ide`):

- Move `pkgs/by-name/co/code-cursor` → `pkgs/by-name/cu/cursor`
- Rename FHS convenience attrs in `all-packages.nix`
- Add dated `warnAlias` entries in `aliases.nix` (ASCIIbetical)
- Update in-tree consumers (`t3code`) so aliases are not used inside Nixpkgs
- Document the rename in 26.11 release notes

`pname`, binaries, and store naming stay `cursor`. Target name is `cursor` (not `cursor-ide`) because upstream brands the product as Cursor, and `cursor-cli` already covers the CLI (same pattern as `kiro` / `kiro-cli`).

## Automation / AI disclosure

This PR was prepared with assistance from Cursor Agent (model: Cursor Grok 4.5). A human author reviewed the diff, naming policy, alias placement, and in-tree call sites before submission. Commit(s) include an `Assisted-by:` trailer per [CONTRIBUTING.md § Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Test plan

- [ ] `nixpkgs-review pr <this>` on linux/darwin as applicable
- [ ] Confirm `pkgs.cursor` evaluates and builds
- [ ] Confirm `pkgs.code-cursor` still evaluates via `warnAlias`
- [ ] Maintainer review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543625
base-commit: 6f31c2529024d14916da3ea3e84d886ef67d3084
