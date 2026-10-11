From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome: remove unused installerIso module
Date: Sun, 11 Oct 2026 14:35:56 +0000
Message-ID: <572834.patch.5f66d26746b0@nixpkgs.nixlore.dev>
In-Reply-To: <572834@nixpkgs.nixlore.dev>
References: <572834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572834/commits/5f66d26746b09b9ce0dae2d593f75fe3d4b8ff59
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/default.nix   |  3 ---
 pkgs/desktops/gnome/installer.nix | 22 ----------------------
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/installer.nix

diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 1fd527d60fc3..0375cc05d60f 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -17,9 +17,6 @@ lib.makeScope pkgs.newScope (
     # This will go away, do not use outside Nixpkgs.
     _gdkPixbufCacheBuilder_DO_NOT_USE = callPackage ./gdk-pixbuf-cache-builder.nix { };
 
-    # ISO installer
-    # installerIso = callPackage ./installer.nix {};
-
     #### Core (http://ftp.acc.umu.se/pub/GNOME/core/)
 
     gvfs = pkgs.gvfs.override { gnomeSupport = true; };
diff --git a/pkgs/desktops/gnome/installer.nix b/pkgs/desktops/gnome/installer.nix
deleted file mode 100644
index 3076a9a872cd..000000000000
--- a/pkgs/desktops/gnome/installer.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  isoBaseName ? "nixos-graphical-gnome",
-  system ? builtins.currentSystem,
-  extraModules ? [ ],
-}:
-
-let
-
-  module = ../../../../nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix;
-
-  config =
-    (import ../../../../nixos/lib/eval-config.nix {
-      inherit system;
-      modules = [
-        module
-        { image.baseName = isoBaseName; }
-      ]
-      ++ extraModules;
-    }).config;
-
-in
-config.system.build.isoImage
