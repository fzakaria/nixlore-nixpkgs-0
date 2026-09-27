From: "heizeisaburou" <heizeisaburou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] uxsm: init at 0.1.0
Date: Sun, 27 Sep 2026 20:54:32 +0000
Message-ID: <567642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567642
X-GitHub-Login: heizeisaburou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uxsm is an X11 session manager for `systemd --user`: it runs the window manager as the main process of a user service, prepares the session environment, holds `graphical-session.target` back until a window manager is really up, starts the XDG autostart entries, and tears the whole session down when the desktop exits. It is the X11 counterpart of uwsm, which nixpkgs already has.

- Upstream: https://github.com/heizeisaburou/uxsm
- Release: https://github.com/heizeisaburou/uxsm/releases/tag/v0.1.0

It uses the Go standard library only, so `vendorHash = null`. Besides the binary, the package installs the systemd user units and the manual page, which upstream ships as templates with `@BINDIR@` in them, so `postInstall` substitutes the store path.

I am the author of uxsm; the first commit adds me to `maintainers/maintainer-list.nix`.

###### Things done

- Built on platform(s): x86_64-linux
- Tested the built output: `uxsm version`, `uxsm check`, `uxsm entry --exec --from-table bspwm`, the unit files under `lib/systemd/user`, and the manual page under `share/man/man1`
- Upstream carries a NixOS VM test of the whole session ―LightDM autologin into bspwm through the generated session entry― in `test/nixos/session.nix`, run with `make test-nixos`, and it passes for this revision
- Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567642
base-commit: b646a13af20dcabe363f96473e36f38f187f0100
