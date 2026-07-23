From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] gnome2.libart_lgpl: drop
Date: Thu, 23 Jul 2026 14:52:48 +0000
Message-ID: <544888.patch.fc28d0f6f3ef@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/fc28d0f6f3ef20e11d2d39352de7d1cba485bddc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package was part of the deprecated GNOME 2 desktop, and was unused
in Nixpkgs other than the now-dropped libgnomecanvas.
---
 pkgs/desktops/gnome-2/default.nix                 |  3 +--
 .../gnome-2/platform/libart_lgpl/default.nix      | 15 ---------------
 2 files changed, 1 insertion(+), 17 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/libart_lgpl/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 39bed35583e0..b466576fbe37 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -10,8 +10,6 @@ lib.makeScope pkgs.newScope (
 
     #### PLATFORM
 
-    libart_lgpl = callPackage ./platform/libart_lgpl { };
-
     libglade = callPackage ./platform/libglade { };
 
     gtkglext = callPackage ./platform/gtkglext { };
@@ -57,6 +55,7 @@ lib.makeScope pkgs.newScope (
   gnome_vfs = throw "gnome2.gnome_vfs has been removed"; # 2024-06-27
   gtkhtml = throw "gnome2.gtkhtml has been removed"; # 2023-01-15
   gtkhtml4 = throw "gnome2.gtkhtml4 has been removed"; # 2023-01-15
+  libart_lgpl = throw "gnome2.libart_lpl has been removed as it was deprecated upstream and unused in Nixpkgs"; # 2026-07-23
   libbonobo = throw "gnome2.libbonobo has been removed"; # 2024-06-27
   libbonoboui = throw "gnome2.libbonoboui has been removed"; # 2024-06-27
   libglademm = throw "gnome2.libglademm has been removed"; # 2022-01-15
diff --git a/pkgs/desktops/gnome-2/platform/libart_lgpl/default.nix b/pkgs/desktops/gnome-2/platform/libart_lgpl/default.nix
deleted file mode 100644
index 6cc2d5ceab6a..000000000000
--- a/pkgs/desktops/gnome-2/platform/libart_lgpl/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libart_lgpl";
-  version = "2.3.21";
-  src = fetchurl {
-    url = "mirror://gnome/sources/libart_lgpl/${lib.versions.majorMinor version}/libart_lgpl-${version}.tar.bz2";
-    sha256 = "1yknfkyzgz9s616is0l9gp5aray0f2ry4dw533jgzj8gq5s1xhgx";
-  };
-  meta.mainProgram = "libart2-config";
-}
