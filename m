From: "ljQAQ233" <ljQAQ233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] realvnc-vnc-viewer: 7.15.1 -> 8.5.0, unavailable urls fixed
Date: Wed, 26 Aug 2026 15:44:52 +0000
Message-ID: <556768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556768
X-GitHub-Login: ljQAQ233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update RealVNC Connect Viewer from 7.15.1 to 8.5.0.

The upstream changed their download format and layout in 8.x:
- Linux switched from `.rpm` at `viewer.files` to `.rpm` at `realvnc-connect-viewer`, with desktop/icon filenames changed.
- The hardcoded binary `/usr/bin/xdg-mime`. So, wrap the package in `buildFHSEnv`, avoiding a crash when opening the browser or signing in.
- macOS switched from `.dmg` to a `.pkg` installer. Repackaged with `xar` + `cpio`, matching how other `.pkg`-based packages (e.g. `enpass-mac`) are handled.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556768
base-commit: eb0b16891e841575f77c31e3698eb047f55c25d8
