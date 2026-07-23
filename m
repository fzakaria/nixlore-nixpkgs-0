From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] gnome2.gtksourceview: drop
Date: Thu, 23 Jul 2026 14:52:50 +0000
Message-ID: <544888.patch.df73e630de28@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/df73e630de285dbc50a755134c5528d5eda5e89a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtksourceview is maintained upstream, but the gtk2-based branch is
long-deprecated. the gtk2 engine is also being removed from Nixpkgs.
---
 pkgs/desktops/gnome-2/default.nix             |  5 +-
 .../gnome-2/desktop/gtksourceview/default.nix | 83 -------------------
 2 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 7f16c1bf4baa..194a860fff97 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -12,10 +12,6 @@ lib.makeScope pkgs.newScope (
 
     gtkglext = callPackage ./platform/gtkglext { };
 
-    #### DESKTOP
-
-    gtksourceview = callPackage ./desktop/gtksourceview { };
-
   }
 )
 // lib.optionalAttrs config.allowAliases {
@@ -66,6 +62,7 @@ lib.makeScope pkgs.newScope (
   libgnome = throw "gnome2.libgnome has been removed"; # 2024-06-27
   libgnomeui = throw "gnome2.libgnomeui has been removed"; # 2024-06-27
   libgtkhtml = throw "gnome2.libgtkhtml has been removed"; # 2023-01-15
+  libgtksourceview = throw "gnome2.libgtksourceview has been removed as it was unmaintained upstream and depended on the deprecated GTK2 engine. Consider using gtksourceview3, gtksourceview4, or gtksourceview5 instead."; # 2026-07-23
   libIDL = throw "gnome2.libIDL has been removed as it has been archived upstream since July 2014"; # 2026-07-23
   ORBit2 = throw "gnome2.ORBit2 has been removed as it has been archived upstream since July 2016"; # 2026-07-23
   python_rsvg = throw "gnome2.python_rsvg has been removed"; # 2023-01-14
diff --git a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
deleted file mode 100644
index f7035701133f..000000000000
--- a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  autoreconfHook,
-  gtk-doc,
-  pkg-config,
-  atk,
-  cairo,
-  glib,
-  gnome-common,
-  gtk2,
-  pango,
-  libxml2Python,
-  perl,
-  intltool,
-  gettext,
-  gtk-mac-integration-gtk2,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtksourceview";
-  version = "2.10.5";
-
-  src =
-    let
-      inherit (finalAttrs) pname version;
-    in
-    fetchurl {
-      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-      sha256 = "c585773743b1df8a04b1be7f7d90eecdf22681490d6810be54c81a7ae152191e";
-    };
-
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    (fetchpatch {
-      name = "change-igemacintegration-to-gtkosxapplication.patch";
-      url = "https://gitlab.gnome.org/GNOME/gtksourceview/commit/e88357c5f210a8796104505c090fb6a04c213902.patch";
-      sha256 = "0h5q79q9dqbg46zcyay71xn1pm4aji925gjd5j93v4wqn41wj5m7";
-    })
-    (fetchpatch {
-      name = "update-to-gtk-mac-integration-2.0-api.patch";
-      url = "https://gitlab.gnome.org/GNOME/gtksourceview/commit/ab46e552e1d0dae73f72adac8d578e40bdadaf95.patch";
-      sha256 = "0qzrbv4hpa0v8qbmpi2vp575n13lkrvp3cgllwrd2pslw1v9q3aj";
-    })
-  ];
-
-  # Fix build with gcc 14
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    autoreconfHook
-    gtk-doc
-  ];
-
-  buildInputs = [
-    atk
-    cairo
-    glib
-    gtk2
-    pango
-    libxml2Python
-    perl
-    gettext
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    gnome-common
-    gtk-mac-integration-gtk2
-  ];
-
-  doCheck = false; # requires X11 daemon
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    pkgConfigModules = [ "gtksourceview-2.0" ];
-  };
-})
