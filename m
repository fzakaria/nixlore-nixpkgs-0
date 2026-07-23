From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] gnome2.GConf: drop
Date: Thu, 23 Jul 2026 14:52:44 +0000
Message-ID: <544888.patch.1820a6c2b2d1@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/1820a6c2b2d1c70c3ace83d7748c3f5c41954e35
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GConf has long been replaced by GSettings and dconf, and was last
touched upstream in October 2015. It also depends on old software
versions such as Python 3.12, and holds back the removal of several
GTK2-dependent packages which are being removed.
---
 pkgs/desktops/gnome-2/default.nix             |  3 +-
 .../gnome-2/platform/GConf/default.nix        | 65 -------------------
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/GConf/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index e05c6627f5d9..ba20da082c7e 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -20,8 +20,6 @@ lib.makeScope pkgs.newScope (
 
     libglade = callPackage ./platform/libglade { };
 
-    GConf = callPackage ./platform/GConf { };
-
     libgnomecanvas = callPackage ./platform/libgnomecanvas { };
 
     gtkglext = callPackage ./platform/gtkglext { };
@@ -59,6 +57,7 @@ lib.makeScope pkgs.newScope (
   gnomeicontheme = throw "gnome2.gnomeicontheme has been removed, please use top-level gnome-icon-theme";
   gnome_common = throw "gnome2.gnome_common has been removed, please use top-level gnome-common";
 
+  GConf = throw "gnome2.GConf has been removed as it was long deprecated upstream. Consider using gsettings and dconf instead."; # 2026-07-23
   gnome-common = throw "gnome2.gnome-common has been removed as it was deprecated upstream and unused in Nixpkgs"; # Added 2026-07-23
   gnome_mime_data = throw "gnome2.gnome_mime_data has been removed as it was unused in Nixpkgs"; # 2026-07-23
   gnome_python = throw "gnome2.gnome_python has been removed"; # 2023-01-14
diff --git a/pkgs/desktops/gnome-2/platform/GConf/default.nix b/pkgs/desktops/gnome-2/platform/GConf/default.nix
deleted file mode 100644
index d0fc6799c2a8..000000000000
--- a/pkgs/desktops/gnome-2/platform/GConf/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  dbus-glib,
-  glib,
-  ORBit2,
-  libxml2,
-  polkit,
-  python312,
-  intltool,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gconf";
-  version = "3.2.6";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/GConf/${lib.versions.majorMinor version}/GConf-${version}.tar.xz";
-    sha256 = "0k3q9nh53yhc9qxf1zaicz4sk8p3kzq4ndjdsgpaa2db0ccbj4hr";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  strictDeps = true;
-
-  buildInputs = [
-    ORBit2
-    libxml2
-  ]
-  # polkit requires pam, which requires shadow.h, which is not available on
-  # darwin
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) polkit;
-
-  propagatedBuildInputs = [
-    glib
-    dbus-glib
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    python312
-    glib
-  ];
-
-  configureFlags =
-    # fixes the "libgconfbackend-oldxml.so is not portable" error on darwin
-    lib.optionals stdenv.hostPlatform.isDarwin [ "--enable-static" ];
-
-  postPatch = ''
-    2to3 --write --nobackup gsettings/gsettings-schema-convert
-  '';
-
-  meta = {
-    homepage = "https://projects.gnome.org/gconf/";
-    description = "Deprecated system for storing application preferences";
-    platforms = lib.platforms.unix;
-  };
-}
