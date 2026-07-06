From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] orca-slicer: add gsettings-desktop-schemas to fix Wayland rendering and file-chooser crash
Date: Mon, 06 Jul 2026 20:08:13 +0000
Message-ID: <539063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539063
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`wrapGAppsHook3` is already in `nativeBuildInputs`, but it only wraps the binary with the GSettings schemas found among the **`buildInputs`**. `gsettings-desktop-schemas` isn't there, so its schemas (`org.gnome.desktop.*`) never reach the wrapper's `XDG_DATA_DIRS`, and GTK aborts / misbehaves whenever it reads them. In practice this causes, on a stock install:

- **Broken rendering on Wayland** — `org.gnome.desktop.interface` scaling/text-scaling can't be read, so the UI renders as tiny, overlapping, unreadable text.
- **Crash when opening the GTK file chooser** — importing a model aborts the app (see the `Gtk-CRITICAL` logs in #513195).

### Related

- Addresses #513195 (crash / no preview — matching `Gtk-CRITICAL` logs).
- #509657 works around a similar Wayland issue by forcing `GDK_BACKEND=x11` (XWayland); this fixes the root cause instead, keeping native Wayland.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539063
base-commit: ddf48ee53f9a43debcfccd9cba7bd7b1f6873cec
