From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nordvpn: regenerate gui pubspec.lock.json in updateScript
Date: Thu, 24 Sep 2026 04:46:19 +0000
Message-ID: <566391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566391
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What this does

`nix-update-script` bumps `version`/`hash` but has no concept of Flutter's `pubspec.lock.json`, so the GUI subpackage's lockfile would silently go stale on every bot-triggered update (working fine until upstream's Flutter deps actually change). Adds a `pubspecSource` derivation to `gui.nix` that regenerates `pubspec.lock.json` from `$src/gui/pubspec.lock` via `yq-go`, and chains it after `nix-update` in `package.nix` using `_experimental-update-script-combinators.sequence`. This is the same pattern already used by `kazumi`, `butterfly`, and other Flutter packages in nixpkgs for this exact problem.

No functional change to the built packages — this only touches `passthru.updateScript`.

## Verification

- `nix build .#nordvpn.cli .#nordvpn.gui` succeeds.
- Simulated a real update end-to-end: rolled the pinned version back to 5.3.0, ran the actual generated `updateScript` command (not a shortcut — same path `maintainers/scripts/update.nix` uses, including `UPDATE_NIX_ATTR_PATH`). `nix-update` correctly detected `5.3.0 -> 5.4.0` from upstream's real GitHub releases and fixed `version`/`hash`; the chained step regenerated `pubspec.lock.json` byte-identical to the currently committed file.
- Confirmed no conflict with #564752 (also touches `package.nix`, but a disjoint region — verified by applying that PR's `package.nix` patch on top of this branch, which applies cleanly).

## AI disclosure (per [CONTRIBUTING.md § Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy))

Prepared with Claude Code (Claude Sonnet 5 / `claude-sonnet-5`), disclosed per-commit via `Assisted-by:` trailer. I reviewed the diff and the verification above myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566391
base-commit: 3475a3172c4017590caf27a8ca242a4229a23838
