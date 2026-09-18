From: "annejan" <annejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qtpass: 1.7.0 -> 1.8.3, build with Qt 6
Date: Fri, 18 Sep 2026 22:13:43 +0000
Message-ID: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream maintainer here. Version bump to the current release; supersedes the automated #563069 (1.8.0), which is already outdated: 1.8.1 is a security and bug-fix release on top of 1.8.0, and 1.8.2 and 1.8.3 (2026-10-06) followed with bug fixes.

Changelog: https://github.com/IJHack/QtPass/blob/v1.8.3/CHANGELOG.md — 1.8.3 (2026-10-06): a failed save no longer loses the typed entry (the password dialog stays open and says why encryption failed). 1.8.2 (2026-09-24): Git auto push/pull settings are saved again; the metainfo installs as `org.qtpass.QtPass.metainfo.xml`. 1.8.1 (2026-09-15) notably runs WSL commands without a login shell (no more word-splitting of entry paths), passes `--no-encrypt-to` to gpg, only linkifies http(s) URLs, hardens the single-instance IPC and fixes new folders inheriting recipients. 1.8.0 (2026-09-13) added built-in TOTP, key import, a process output panel and 14 languages.

Second commit moves the build to **Qt 6** (`libsForQt5` → `qt6Packages`): 1.8.x still compiles against Qt 5.15, but it is developed, tested and released on Qt 6 and 2.0 will require it. Details:
- nixpkgs keeps `lrelease`/`lupdate` in `qttools`, not next to qmake. `CONFIG += lrelease` resolves the tool through `qtPrepareTool`, which ignores `QMAKE_LRELEASE` and only honours `QT_TOOL.lrelease.binary` (#214765), so that is passed in `qmakeFlags`, as openrgb and qview do; `QMAKE_LUPDATE` covers qtpass.pri's lupdate.
- `main/main.pro` installs the desktop file, metainfo and both icons itself since 1.8.0, so `postInstall` shrinks to the man page (the old `install -D artwork/icon.svg …` would have overwritten the properly named `artwork/qtpass-icon.svg` install).
- `--replace` → `--replace-fail`; the `/usr/bin/qrencode` default it patches still exists in `src/qtpass.cpp`.

`hash` is the NAR SRI of the unpacked `v1.8.3` tag, computed the same way as (and cross-checked against) the existing 1.7.0, the bot's 1.8.0 and this PR's earlier 1.8.1 hashes, which all reproduce.

Given the security fixes a backport to the current stable release would make sense (`backport release-25.11`).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux — no Nix on this machine, so this needs a reviewer build: the Qt 6 switch is the part that has not been built in nixpkgs before (upstream CI builds the 1.8 branch on Qt 5.15, 6.8 and 6.11)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Prepared with AI assistance (Claude Code) under my review; the version, hash and the checks above are mine.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01JuQsrHonihp1nARE7bzstc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564728
base-commit: 97a1da568c9befe61fdf7acbd5568b6c879dd8d6
