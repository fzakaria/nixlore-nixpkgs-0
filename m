From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] gnome2.libgnomecanvas: drop
Date: Thu, 23 Jul 2026 14:52:47 +0000
Message-ID: <544888.patch.0ac490ec71ce@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/0ac490ec71cea78f77f76d8b9d84c67e57c34455
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgnomecanvas has been archived upstram as it was last touched in April
2012. It also depends on the deprecated GTK2 engine, which is being
removed from Nixpkgs.
---
 pkgs/desktops/gnome-2/default.nix             |  3 +-
 .../platform/libgnomecanvas/default.nix       | 39 -------------------
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/libgnomecanvas/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 65f55f4e77e3..39bed35583e0 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -14,8 +14,6 @@ lib.makeScope pkgs.newScope (
 
     libglade = callPackage ./platform/libglade { };
 
-    libgnomecanvas = callPackage ./platform/libgnomecanvas { };
-
     gtkglext = callPackage ./platform/gtkglext { };
 
     #### DESKTOP
@@ -62,6 +60,7 @@ lib.makeScope pkgs.newScope (
   libbonobo = throw "gnome2.libbonobo has been removed"; # 2024-06-27
   libbonoboui = throw "gnome2.libbonoboui has been removed"; # 2024-06-27
   libglademm = throw "gnome2.libglademm has been removed"; # 2022-01-15
+  libgnomecanvas = throw "gnome2.libgnomecanvas has been removed as it has been archived upstream since April 2012"; # 2026-07-23
   libgnomecanvasmm = throw "gnome2.libgnomecanvasmm has been removed"; # 2022-01-15
   libgnomecups = throw "gnome2.libgnomecups has been removed"; # 2023-01-15
   libgnomeprint = throw "gnome2.libgnomeprint has been removed"; # 2023-01-15
diff --git a/pkgs/desktops/gnome-2/platform/libgnomecanvas/default.nix b/pkgs/desktops/gnome-2/platform/libgnomecanvas/default.nix
deleted file mode 100644
index 2c6b6e2a546f..000000000000
--- a/pkgs/desktops/gnome-2/platform/libgnomecanvas/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk2,
-  intltool,
-  libart_lgpl,
-  libglade,
-  glib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgnomecanvas";
-  version = "2.30.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgnomecanvas/${lib.versions.majorMinor version}/libgnomecanvas-${version}.tar.bz2";
-    sha256 = "0h6xvswbqspdifnyh5pm2pqq55yp3kn6yrswq7ay9z49hkh7i6w5";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-
-  buildInputs = [ libglade ];
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    glib
-  ];
-  propagatedBuildInputs = [
-    libart_lgpl
-    gtk2
-  ];
-}
