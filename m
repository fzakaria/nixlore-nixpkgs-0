From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] gnome2.libIDL: drop
Date: Thu, 23 Jul 2026 14:52:46 +0000
Message-ID: <544888.patch.ece1292c952e@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/ece1292c952e33bae726963037b6c49cc21a64fc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libIDL is part of the deprecated GNOME 2 desktop, which is being removed
from Nixpkgs. It was archived upstream after having been last touched
July 2014.
---
 pkgs/desktops/gnome-2/default.nix             |  5 +--
 .../gnome-2/platform/libIDL/default.nix       | 40 -------------------
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/libIDL/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 70abd89a459c..65f55f4e77e3 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -10,10 +10,6 @@ lib.makeScope pkgs.newScope (
 
     #### PLATFORM
 
-    libIDL = callPackage ./platform/libIDL {
-      gettext = if stdenv.hostPlatform.isDarwin then pkgs.gettext else null;
-    };
-
     libart_lgpl = callPackage ./platform/libart_lgpl { };
 
     libglade = callPackage ./platform/libglade { };
@@ -73,6 +69,7 @@ lib.makeScope pkgs.newScope (
   libgnome = throw "gnome2.libgnome has been removed"; # 2024-06-27
   libgnomeui = throw "gnome2.libgnomeui has been removed"; # 2024-06-27
   libgtkhtml = throw "gnome2.libgtkhtml has been removed"; # 2023-01-15
+  libIDL = throw "gnome2.libIDL has been removed as it has been archived upstream since July 2014"; # 2026-07-23
   ORBit2 = throw "gnome2.ORBit2 has been removed as it has been archived upstream since July 2016"; # 2026-07-23
   python_rsvg = throw "gnome2.python_rsvg has been removed"; # 2023-01-14
 }
diff --git a/pkgs/desktops/gnome-2/platform/libIDL/default.nix b/pkgs/desktops/gnome-2/platform/libIDL/default.nix
deleted file mode 100644
index 620dae7ce464..000000000000
--- a/pkgs/desktops/gnome-2/platform/libIDL/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  flex,
-  bison,
-  pkg-config,
-  glib,
-  gettext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libIDL";
-  version = "0.8.14";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libIDL/${lib.versions.majorMinor version}/libIDL-${version}.tar.bz2";
-    sha256 = "08129my8s9fbrk0vqvnmx6ph4nid744g5vbwphzkaik51664vln5";
-  };
-
-  strictDeps = true;
-
-  buildInputs = [
-    glib
-    gettext
-  ];
-
-  nativeBuildInputs = [
-    flex
-    bison
-    pkg-config
-  ];
-
-  configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    # before openembedded removed libIDL
-    # the result was always ll https://lists.openembedded.org/g/openembedded-core/topic/85775262?p=%2C%2C%2C20%2C0%2C0%2C0%3A%3A%2C%2C%2C0%2C0%2C0%2C85775262
-    "libIDL_cv_long_long_format=ll"
-  ];
-  meta.mainProgram = "libIDL-config-2";
-}
