From: "knikou01" <knikou01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hyprkbm: init at 0.1.0
Date: Wed, 28 Oct 2026 17:08:34 +0000
Message-ID: <580136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580136
X-GitHub-Login: knikou01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprKBM is a keybind manager for Hyprland's Lua configuration (Hyprland 0.55+). It shows every bind from `hyprland.lua` and its own on a keyboard. It adds, overrides or removes binds without editing `hyprland.lua`, and a user service keeps them applied across reloads.

Homepage: https://github.com/phos-org/hyprKBM
Release: https://github.com/phos-org/hyprKBM/releases/tag/v0.1.0

The tools are Python (standard library only) and are wrapped with Lua 5.4 (it reads `hyprland.lua`), Quickshell (the panel and the cheatsheet) and libnotify on their PATH. `hyprctl` comes from the user's running Hyprland. The package ships a systemd user unit, `hyprkbm-watch.service`.

**Automation/AI disclosure:** the package expression, both commits and this description were drafted with Claude Code (Claude Opus 5.5), and both commits carry an `Assisted-by:` trailer. Claude Code also ran the build and the tests below. I have read the expression and this description, I understand them, and I'm responsible for them. I'm one of hyprKBM's upstream developers and will maintain the package.

**Testing** (x86_64-linux, run by Claude Code in a `nixos/nix` container against this branch): `nix-build -A hyprkbm` succeeds. Then every binary in `result/bin`:
- `hyprkbm` runs `--version`, `--help`, `--binds`, `--export md` and `--status` against a sample `hyprland.lua`, which exercises the wrapped Lua 5.4.
- `hyprkbm-apply --preview` validates its input and reports the error as JSON.
- `hyprkbm-watch` exits cleanly with "not inside a Hyprland session".

All three wrappers put Lua, Quickshell and `notify-send` on PATH, and the unit's `ExecStart` points into the store. The panel and the cheatsheet need a running Hyprland session, so they weren't exercised in the container.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580136
base-commit: f6ac658dfec979a07e284885288fa55cbf9f5172
