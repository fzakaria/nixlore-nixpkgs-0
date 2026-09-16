From: "vendul0g" <vendul0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caido-desktop: install icon at correct hicolor size
Date: Wed, 16 Sep 2026 08:24:03 +0000
Message-ID: <563812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563812
X-GitHub-Login: vendul0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream AppImage ships `caido.png` as a 256x256 image under `usr/share/icons/hicolor/256x256/apps`, but the derivation copied it into the `512x512` directory. This violates the hicolor icon theme spec and breaks icon resolution in some desktop environments (e.g. the icon is not shown in the KDE Plasma taskbar).

Copy the whole upstream icon tree instead, matching how other AppImage packages (e.g. `jan`, `buttercup-desktop`, `sonixd`) handle it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/` (verified the icon now installs to `hicolor/256x256/apps/caido.png`)
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563812
base-commit: b1b875982b17dabde9b4a37f3e229e74913e6db3
