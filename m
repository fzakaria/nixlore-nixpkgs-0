From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/59] zoom-us: remove Plasma 5 code paths
Date: Sat, 02 Aug 2025 07:02:20 +0000
Message-ID: <430298.patch.23850b966a2c@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/23850b966a2c46122c71ce60b607daab5a552e69
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom-us/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 544974f145e0..584e0e08c9e4 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -15,7 +15,6 @@
   # Whether to support XDG portals at all
   xdgDesktopPortalSupport ? (
     plasma6XdgDesktopPortalSupport
-    || plasma5XdgDesktopPortalSupport
     || lxqtXdgDesktopPortalSupport
     || gnomeXdgDesktopPortalSupport
     || hyprlandXdgDesktopPortalSupport
@@ -26,9 +25,6 @@
   # This is Plasma 6 (KDE) XDG portal support
   plasma6XdgDesktopPortalSupport ? false,
 
-  # This is Plasma 5 (KDE) XDG portal support
-  plasma5XdgDesktopPortalSupport ? false,
-
   # This is LXQT XDG portal support
   lxqtXdgDesktopPortalSupport ? false,
 
@@ -222,7 +218,6 @@ let
     ]
     ++ lib.optional xdgDesktopPortalSupport pkgs.xdg-desktop-portal
     ++ lib.optional plasma6XdgDesktopPortalSupport pkgs.kdePackages.xdg-desktop-portal-kde
-    ++ lib.optional plasma5XdgDesktopPortalSupport pkgs.plasma5Packages.xdg-desktop-portal-kde
     ++ lib.optional lxqtXdgDesktopPortalSupport pkgs.lxqt.xdg-desktop-portal-lxqt
     ++ lib.optionals gnomeXdgDesktopPortalSupport [
       pkgs.xdg-desktop-portal-gnome
