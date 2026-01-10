From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] xorg.gccmakedep: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:22 +0000
Message-ID: <478700.patch.79471cff74ff@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/79471cff74ffd6480d2929382dfc4bf7390053a4
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nx-libs/package.nix | 3 ++-
 pkgs/by-name/xl/xlife/package.nix   | 5 +++--
 pkgs/servers/x11/xorg/default.nix   | 2 --
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 616ab0ee164c..04689a184bfe 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -5,6 +5,7 @@
   automake,
   fetchFromGitHub,
   fetchpatch,
+  gccmakedep,
   libjpeg_turbo,
   libpng,
   libtool,
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     libtool
     pkg-config
     which
-    xorg.gccmakedep
+    gccmakedep
     xorg.imake
   ];
   buildInputs = [
diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index 45e297643afe..758a3b618b6a 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchsvn,
   xorg,
+  gccmakedep,
 }:
 
 stdenv.mkDerivation {
@@ -15,8 +16,8 @@ stdenv.mkDerivation {
     sha256 = "1gadlcp32s179kd7ypxr8cymd6s060p6z4c2vnx94i8bmiw3nn8h";
   };
 
-  nativeBuildInputs = with xorg; [
-    imake
+  nativeBuildInputs = [
+    xorg.imake
     gccmakedep
   ];
   buildInputs = [ xorg.libX11 ];
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 4f45ed49b00f..36741f36ac26 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -38,7 +38,6 @@
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
-  gccmakedep,
   iceauth,
   ico,
   imake,
@@ -208,7 +207,6 @@
 self: with self; {
 
   inherit
-    gccmakedep
     iceauth
     ico
     imake
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 3df08e797e7c..809aac56ab65 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -110,6 +110,7 @@ self: super:
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
   libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
   fonttosfnt = lib.warnOnInstantiate "fonttosfnt has been removed from xorg namespace, use pkgs.fonttosfnt instead" pkgs.fonttosfnt; # added 2026-01-10
+  gccmakedep = lib.warnOnInstantiate "gccmakedep has been removed from xorg namespace, use pkgs.gccmakedep instead" pkgs.gccmakedep; # added 2026-01-10
   luit = lib.warnOnInstantiate "luit has been removed from xorg namespace, use pkgs.luit instead" pkgs.luit; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
