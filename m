From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nuclear: 0.6.48 -> 1.58.0
Date: Mon, 07 Dec 2026 23:03:40 +0000
Message-ID: <598993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598993
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description

Update `nuclear` from 0.6.48 to 1.58.0.

Upstream rewrote the application (now "Nuclear Player", Tauri-based) and moved releases to the `player@<version>` tag scheme, so the `v<version>` AppImage this package used no longer exists. This carries forward the packaging from #586518 — new tag and asset naming, the homepage move to `nuclearplayer.com`, and the runtime fixes for the bundled GLib — with the version bumped to the current release and the hash verified against the published asset.

#586518 has had no author activity since 11 November, and #522744 since June, so I'm proposing this as the way to land the update rather than leave the package at 0.6.48. The commit credits @Dev380 as co-author for the packaging work; I'm happy to close this if either author returns to their PR.

Also adds `sourceProvenance = [ binaryNativeCode ]`, since this wraps a prebuilt binary. Building from source (as attempted in #522744) is out of scope here.

Upstream release notes: https://github.com/nukeop/nuclear/releases/tag/player%401.58.0

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nix-build -A nuclear` succeeds and the wrapper produces `bin/nuclear` plus a desktop entry, but I could not launch it — the environment I built in has no display, so the runtime check is still open. A "works here" from someone on a desktop session would settle it.

The release-note entry is left unchecked: this branch is based on `master` at `ec6904f79`, which predates `doc/release-notes/rl-2705.section.md`. Happy to add one after rebasing if reviewers want it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598993
base-commit: dec10e5cc53993f5f9f80b64b3bd827ae1cb0f2d
