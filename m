From: "zackees" <zackees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Wayland session exposes no GSettings schemas to unwrapped GTK apps; WebKitGTK gets a negative devicePixelRatio
Date: Sun, 13 Sep 2026 01:22:53 +0000
Message-ID: <562732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562732
X-GitHub-Login: zackees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

On a NixOS Plasma (Wayland) session, GTK3 applications that are **not** built and wrapped by nixpkgs (a Python wheel bundling a Tauri/WebKitGTK binary, AppImages, anything run under nix-ld or `nix-shell -p gtk3 webkitgtk_4_1`) cannot see the `org.gnome.desktop.interface` GSettings schema. GTK's Wayland backend derives the font DPI (`gtk-xft-dpi`, `gdk_screen_get_resolution()`) from that schema, so it reports the DPI as unknown (-1).

Most GTK apps survive that. WebKitGTK does not: its GTK3 build multiplies the -1 by 1024, only rejects exactly -1, and turns the result into a page zoom of -1/96. Pages then report `devicePixelRatio = -0.0208`, negative `innerWidth`, and their layout collapses to one word per line. (That guard is a WebKit bug too; reported separately.) Plain WebKitGTK `MiniBrowser` from `nix-shell -p webkitgtk_4_1` shows the same, so it is not specific to the app.

## Steps to reproduce

1. NixOS with `services.desktopManager.plasma6.enable = true`, log into a Wayland session (fractional scaling not required, but this host has 1.5/1.75).
2. Check what the session exposes:
   ```sh
   for d in $(echo $XDG_DATA_DIRS | tr ':' ' ') /run/current-system/sw/share; do
     [ -f "$d/glib-2.0/schemas/gschemas.compiled" ] && echo "$d"
   done
   ```
   Nothing prints: no data dir on the session path carries a compiled schema set.
3. Run any unwrapped GTK3/WebKitGTK program, e.g. `nix-shell -p webkitgtk_4_1 --run "$(nix-build '<nixpkgs>' -A webkitgtk_4_1 --no-out-link)/libexec/webkit2gtk-4.1/MiniBrowser <url>"` where the page logs `window.devicePixelRatio` and `innerWidth`.

Observed: `dpr=-0.0208 inner=-76800x-53088` (GTK integer scale 2 times -1/96), and MiniBrowser prints `GLib-GIO-CRITICAL **: g_settings_schema_source_lookup: assertion 'source != NULL' failed`.

Expected: `dpr=2`, sane dimensions. That is exactly what happens after adding the schema to the environment:
```sh
nix-shell -p webkitgtk_4_1 gsettings-desktop-schemas --run 'export XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH:$XDG_DATA_DIRS; ...'
```
or system-wide with `environment.systemPackages = [ pkgs.gsettings-desktop-schemas ];`.

## Why it only shows up on NixOS

nixpkgs-built GTK apps get their schema paths baked in by `wrapGAppsHook`, so they never notice. Foreign binaries rely on `XDG_DATA_DIRS`, and the Plasma module does not pull `gsettings-desktop-schemas` into the system profile. On other distributions the schema is always present because GNOME or GTK packaging depends on it.

## Suggested fix

Either have the Plasma (or the GTK/`programs.dconf`) module add `gsettings-desktop-schemas` to `environment.systemPackages` when a Wayland session is enabled, or document in the nix-ld / "running non-nix GTK binaries" guidance that this package is required for correct font DPI on Wayland.

## Environment

- NixOS, Plasma 6.6.6, KWin Wayland, two monitors at 1.5x and 1.75x
- gtk3 3.24.52, webkitgtk 2.52.6 (abi 4.1), gsettings-desktop-schemas not installed system-wide
- Reproduced with the `fastled` Python wheel's Tauri viewer and with WebKitGTK MiniBrowser

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562732
