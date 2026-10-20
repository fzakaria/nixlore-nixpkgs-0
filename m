From: "Muddyblack" <Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tidesi, tidesi-app, tidesi-cli: init at 4.0.0
Date: Tue, 20 Oct 2026 11:43:25 +0000
Message-ID: <576364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576364
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Tidesi](https://github.com/Muddyblack/tidesi), a monitor for SI/AI provider usage limits and quotas (Claude, Codex, Copilot, Gemini/Antigravity, Cursor, ...). I am the upstream author and add myself as maintainer. The `maintainers: add muddyblack` commit is the same one as in #574161; whichever PR merges second drops it when rebased.

- `tidesi`: the KDE Plasma 6 panel widget (`share/plasma/plasmoids/org.muddyblack.tidesi`).
- `tidesi-app`: the tray app with a floating pill, for any desktop with a tray (`bin/tidesi`), with an app-menu entry.
- `tidesi-cli`: the command line frontend (`tidesi-cli`, `get-ai-usage`), without Qt.

All three build from the `v4.0.0` tag, run no network access in the sandbox and have an install check. Python and `secret-tool` are pinned to store paths, since plasmashell's `PATH` has no Python on NixOS. `strictDeps` and `__structuredAttrs` are set; `bash` is a runtime input so the scripts' `#!/usr/bin/env bash` lines get patched. `passthru.updateScript` is `nix-update-script`.

The Quickshell/Hyprland panel, the Windows app and the macOS app are not part of these packages; the upstream flake builds the panel.

Disclosure per the automation/AI policy: the package files, commits and this description were written with Claude Code (claude-opus-5-5 and claude-sonnet-5-5); the commits carry `Assisted-by:` trailers. Opened as a draft until I have reviewed it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (install checks: `tidesi-cli --help`, `tidesi --selftest`, plasmoid files and translations present).
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576364
base-commit: 80565cd4831dfcfaeebbdae4b6c5a2d11e4ec93d
