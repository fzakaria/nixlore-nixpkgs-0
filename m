From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal: `g_get_system_data_dirs()` ignores system path under UWSM, `XDG_DESKTOP_PORTAL_DIR` workaround needed
Date: Thu, 23 Jul 2026 19:57:54 +0000
Message-ID: <544774.c5062759700@nixpkgs.nixlore.dev>
In-Reply-To: <544774@nixpkgs.nixlore.dev>
References: <544774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544774#issuecomment-5062759700
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We use a different variable for now ([#529088](https://github.com/NixOS/nixpkgs/pull/529088)):
> 
> [nixpkgs/nixos/modules/config/xdg/portal.nix](https://github.com/NixOS/nixpkgs/blob/635f4704a8763b9e5bf86989e400c19951f4d922/nixos/modules/config/xdg/portal.nix#L153)
> 
> Line 153 in [635f470](/NixOS/nixpkgs/commit/635f4704a8763b9e5bf86989e400c19951f4d922)
> 
>  NIX_XDG_DESKTOP_PORTAL_DIR = "/run/current-system/sw/share/xdg-desktop-portal/portals"; 
> **Your session manager probably does not run `dbus-update-activation-environment` to propagate it to user services.**

It runs, but it doesn't propagate enough env. vars.

```diff
diff --git a/stow/niri/.config/niri/config.kdl b/stow/niri/.config/niri/config.kdl
index 41033b0..dfe6272 100644
--- a/stow/niri/.config/niri/config.kdl
+++ b/stow/niri/.config/niri/config.kdl
@@ -8,8 +8,8 @@ gestures {
     }
 }

-spawn-at-startup "dbus-update-activation-environment" "--systemd" "WAYLAND_DISPLAY" "DISPLAY" "XDG_CURRENT_DESKTOP"
-spawn-at-startup "systemctl" "--user" "import-environment" "WAYLAND_DISPLAY" "DISPLAY" "XDG_CURRENT_DESKTOP"
+spawn-at-startup "dbus-update-activation-environment" "--systemd" "WAYLAND_DISPLAY" "DISPLAY" "XDG_CURRENT_DESKTOP" "XDG_DESKTOP_PORTAL_DIR" "NIX_XDG_DESKTOP_PORTAL_DIR"
+spawn-at-startup "systemctl" "--user" "import-environment" "WAYLAND_DISPLAY" "DISPLAY" "XDG_CURRENT_DESKTOP" "XDG_DESKTOP_PORTAL_DIR" "NIX_XDG_DESKTOP_PORTAL_DIR"
```
