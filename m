From: "msdone-lwt" <msdone-lwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lx-music-desktop: force X11 backend by default
Date: Sun, 07 Jun 2026 08:44:04 +0000
Message-ID: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Recent Electron versions render incorrectly under Wayland for lx-music-desktop: the main window stays hidden, and dragging, window positioning, the tray icon and the desktop lyrics window all break. Upstream recommends launching with `--ozone-platform=x11` to work around this.

This defaults `commandLineArgs` to `--ozone-platform=x11` so the app works out of the box. Users who want to try Wayland can still override `commandLineArgs` (e.g. to `""`) and set `NIXOS_OZONE_WL=1`.

Upstream reference: https://github.com/lyswhut/lx-music-desktop/pull/2846#issuecomment-4641318543

## Things done

- Built on x86_64-linux; verified the resulting wrapper passes `--ozone-platform=x11`
- Formatted with `nixfmt-rfc-style`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529068
base-commit: 7f12ce469faf84aedb598ef686dbbcdf680648fe
