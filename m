From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: add pciutils and libva to the runtime libraries
Date: Sat, 03 Oct 2026 10:15:01 +0000
Message-ID: <569740.patch.99eab423b40d@nixpkgs.nixlore.dev>
In-Reply-To: <569740@nixpkgs.nixlore.dev>
References: <569740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569740/commits/99eab423b40d07a31b512d483eee5684ec1f4a73
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotify bundles its own CEF runtime rather than using nixpkgs' Electron.
Its libcef.so loads libpci.so.3 for PCI enumeration and libva.so.2 and
libva-drm.so.2 for VA-API by name. They are absent from the wrapper's
library path, leaving these backends unable to initialize.

Add them to Spotify's existing runtime library list. Loader traces from
the rebuilt package confirm that all three libraries initialize where
they previously failed to load.
---
 pkgs/by-name/sp/spotify/linux.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 6a1fc1b18b38..44906e981492 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -57,6 +57,8 @@
   ayatana-ido,
   libdbusmenu,
   libGL,
+  libva,
+  pciutils,
   # High-DPI support: Spotify's --force-device-scale-factor argument
   # not added if `null`, otherwise, should be a number.
   deviceScaleFactor ? null,
@@ -91,10 +93,12 @@ let
     libnotify
     libpng
     libpulseaudio
+    libva
     libxkbcommon
     libgbm
     nss_latest
     pango
+    pciutils
     stdenv.cc.cc
     systemd
     libice
