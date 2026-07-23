From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] gnome2.libglade: drop
Date: Thu, 23 Jul 2026 14:52:49 +0000
Message-ID: <544888.patch.9c2b24d91fc5@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/9c2b24d91fc5308b565a1cf8b01247581f3c1851
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libglade was archived upstream after having last been touched in January
2010. it also depends on the deprecated GTK2 engine, which is being
removed from Nixpkgs.
---
 pkgs/desktops/gnome-2/default.nix             |  3 +-
 .../gnome-2/platform/libglade/default.nix     | 42 -------------------
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/libglade/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index b466576fbe37..7f16c1bf4baa 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -10,8 +10,6 @@ lib.makeScope pkgs.newScope (
 
     #### PLATFORM
 
-    libglade = callPackage ./platform/libglade { };
-
     gtkglext = callPackage ./platform/gtkglext { };
 
     #### DESKTOP
@@ -58,6 +56,7 @@ lib.makeScope pkgs.newScope (
   libart_lgpl = throw "gnome2.libart_lpl has been removed as it was deprecated upstream and unused in Nixpkgs"; # 2026-07-23
   libbonobo = throw "gnome2.libbonobo has been removed"; # 2024-06-27
   libbonoboui = throw "gnome2.libbonoboui has been removed"; # 2024-06-27
+  libglade = throw "gnome2.libglade has been removed as it has been archived upstream since January 2010"; # 2026-07-23
   libglademm = throw "gnome2.libglademm has been removed"; # 2022-01-15
   libgnomecanvas = throw "gnome2.libgnomecanvas has been removed as it has been archived upstream since April 2012"; # 2026-07-23
   libgnomecanvasmm = throw "gnome2.libgnomecanvasmm has been removed"; # 2022-01-15
diff --git a/pkgs/desktops/gnome-2/platform/libglade/default.nix b/pkgs/desktops/gnome-2/platform/libglade/default.nix
deleted file mode 100644
index 4287dc2bf946..000000000000
--- a/pkgs/desktops/gnome-2/platform/libglade/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk2,
-  libxml2,
-  gettext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libglade";
-  version = "2.6.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libglade/${lib.versions.majorMinor version}/libglade-${version}.tar.bz2";
-    sha256 = "1v2x2s04jry4gpabws92i0wq2ghd47yr5n9nhgnkd7c38xv1wdk4";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-  ];
-  buildInputs = [ gtk2 ];
-  propagatedBuildInputs = [ libxml2 ];
-
-  postPatch = ''
-    # uses pkg-config in some places and uses the correct $PKG_CONFIG in some
-    # it's an ancient library so it has very old configure scripts and m4
-    substituteInPlace ./configure \
-      --replace "pkg-config" "$PKG_CONFIG"
-  '';
-
-  env.NIX_LDFLAGS = "-lgmodule-2.0";
-}
