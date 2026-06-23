From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: don't link `/etc/xdg/` uncoditionally
Date: Tue, 23 Jun 2026 12:32:25 +0000
Message-ID: <530382.c4779213552@nixpkgs.nixlore.dev>
In-Reply-To: <530382@nixpkgs.nixlore.dev>
References: <530382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530382#issuecomment-4779213552
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential regressions from removing unconditional `"/etc/xdg"` link. List compiled with AI-assisted auditing of nixpkgs modules and packages.

**Confirmed CI failures**

| Module | Missing path |
|--------|--------------|
| `nixos/modules/services/x11/desktop-managers/xfce.nix` | `/etc/xdg/xfce4` |
| `nixos/modules/services/desktop-managers/pantheon.nix` | `/etc/xdg/io.elementary.desktop.wm.shell` |
| `nixos/modules/system/boot/systemd/user.nix` | `/etc/xdg/user-tmpfiles.d` |

**Likely gaps (hardcoded `/etc/xdg` in enabled modules, no CI yet)**

| Module | Missing path |
|--------|--------------|
| `nixos/modules/services/x11/window-managers/openbox.nix` | `/etc/xdg/openbox/autostart` |
| `nixos/modules/programs/wayland/hyprlock.nix` | `/etc/xdg/hypr/hyprlock.conf` |
| `nixos/modules/services/x11/window-managers/herbstluftwm.nix` | `/etc/xdg/herbstluftwm` |

**User-added `environment.systemPackages` — may break silently (no module declares paths)**

| Package | Store path |
|---------|------------|
| `swaynotificationcenter` | `/etc/xdg/swaync` |
| `qman` | `/etc/xdg/qman` |
| `websurfx` | `/etc/xdg/websurfx` |
| `glava` | `/etc/xdg/glava` |
| `fbmenugen` | `/etc/xdg/fbmenugen` |
| `wmfs` | `/etc/xdg` |
| `openbox` | `/etc/xdg/openbox` |
| `hyprlock` | `/etc/xdg/hypr/hyprlock.conf` |
| `herbstluftwm` | `/etc/xdg/herbstluftwm` |
| `plasma-hud` | `/etc/xdg/autostart/plasma-hud.desktop` |
| `polkit_gnome` | `/etc/xdg/autostart/polkit-gnome-authentication-agent-1.desktop` |
| `gnome-keyring` | `/etc/xdg/autostart/gnome-keyring-*.desktop` |
| `mpd-mpris` | `/etc/xdg/autostart/mpd-mpris.desktop` |
| `radiotray-ng` | `/etc/xdg/autostart` |
| `ianny` | `/etc/xdg/autostart/io.github.zefr0x.ianny.desktop` |
| `headset-charge-indicator` | `/etc/xdg/autostart` |
| `indicator-application-gtk3` | `/etc/xdg/autostart` |
| `pulseaudio-module-xrdp` | `/etc/xdg/autostart` |
| `caprice32` | `/etc/xdg/menus/applications-merged/caprice32.menu` |
| `sgt-puzzles` | `/etc/xdg/menus/applications-merged` |
