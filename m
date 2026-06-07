From: "msdone" <lwt6077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lx-music-desktop: force X11 backend by default
Date: Sun, 07 Jun 2026 08:44:05 +0000
Message-ID: <529068.patch.08ccd95807fe@nixpkgs.nixlore.dev>
In-Reply-To: <529068@nixpkgs.nixlore.dev>
References: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068/commits/08ccd95807feba2da1a50a0f8063fd388bf9668f
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent Electron versions render incorrectly under Wayland: the main
window stays hidden, and dragging, window positioning, the tray icon and
the desktop lyrics window all break. Default commandLineArgs to
--ozone-platform=x11 so the app works out of the box, as recommended
upstream. Users who want Wayland can override commandLineArgs and set
NIXOS_OZONE_WL=1.

https://github.com/lyswhut/lx-music-desktop/pull/2846#issuecomment-4641318543
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 69937ffeb004..189568696e5e 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -11,7 +11,11 @@
   makeDesktopItem,
 
   electron_40,
-  commandLineArgs ? "",
+  # Electron renders incorrectly under Wayland: the window stays hidden and
+  # dragging, window positioning, the tray icon and the desktop lyrics window
+  # all break. Force the X11 backend by default, as recommended upstream.
+  # https://github.com/lyswhut/lx-music-desktop/pull/2846#issuecomment-4641318543
+  commandLineArgs ? "--ozone-platform=x11",
 }:
 
 let
