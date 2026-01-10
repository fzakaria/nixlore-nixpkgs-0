From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] xorg.fonttosfnt: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:20 +0000
Message-ID: <478700.patch.9c5efe846506@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/9c5efe846506a61ed97ca8674b49a301c02a33e5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry/package.nix        | 3 ++-
 pkgs/by-name/cl/clearlyU/package.nix      | 3 ++-
 pkgs/by-name/cr/creep/package.nix         | 3 ++-
 pkgs/by-name/di/dina-font/package.nix     | 3 ++-
 pkgs/by-name/ef/efont-unicode/package.nix | 6 +++---
 pkgs/by-name/en/envypn-font/package.nix   | 3 ++-
 pkgs/by-name/go/gohufont/package.nix      | 3 ++-
 pkgs/by-name/si/siji/package.nix          | 3 ++-
 pkgs/by-name/uc/ucs-fonts/package.nix     | 3 ++-
 pkgs/by-name/un/uni-vga/package.nix       | 3 ++-
 pkgs/by-name/un/unifont/package.nix       | 3 ++-
 pkgs/by-name/uw/uw-ttyp0/package.nix      | 3 ++-
 pkgs/servers/x11/xorg/default.nix         | 2 --
 pkgs/servers/x11/xorg/overrides.nix       | 1 +
 14 files changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ch/cherry/package.nix b/pkgs/by-name/ch/cherry/package.nix
index 55f778cc7372..ee45bb33776d 100644
--- a/pkgs/by-name/ch/cherry/package.nix
+++ b/pkgs/by-name/ch/cherry/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontdir
   ];
 
diff --git a/pkgs/by-name/cl/clearlyU/package.nix b/pkgs/by-name/cl/clearlyU/package.nix
index bba31404b07b..b6e80b6fbd5b 100644
--- a/pkgs/by-name/cl/clearlyU/package.nix
+++ b/pkgs/by-name/cl/clearlyU/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   xorg,
   libfaketime,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
     libfaketime
   ];
diff --git a/pkgs/by-name/cr/creep/package.nix b/pkgs/by-name/cr/creep/package.nix
index f79b3e228f82..c413d25c5896 100644
--- a/pkgs/by-name/cr/creep/package.nix
+++ b/pkgs/by-name/cr/creep/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/di/dina-font/package.nix b/pkgs/by-name/di/dina-font/package.nix
index 4b6c1c613144..312c887f8d0d 100644
--- a/pkgs/by-name/di/dina-font/package.nix
+++ b/pkgs/by-name/di/dina-font/package.nix
@@ -5,6 +5,7 @@
   fontforge,
   bdftopcf,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -27,7 +28,7 @@ stdenv.mkDerivation {
     fontforge
     bdftopcf
     xorg.mkfontscale
-    xorg.fonttosfnt
+    fonttosfnt
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/ef/efont-unicode/package.nix b/pkgs/by-name/ef/efont-unicode/package.nix
index ea63403eac73..2e24df306704 100644
--- a/pkgs/by-name/ef/efont-unicode/package.nix
+++ b/pkgs/by-name/ef/efont-unicode/package.nix
@@ -5,6 +5,7 @@
   libfaketime,
   xorg,
   bdftopcf,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,10 +20,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     libfaketime
     bdftopcf
-  ] ++ (with xorg; [
     fonttosfnt
-    mkfontscale
-  ]);
+    xorg.mkfontscale
+  ];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/en/envypn-font/package.nix b/pkgs/by-name/en/envypn-font/package.nix
index 9c5bda82eeb1..7109a25a4339 100644
--- a/pkgs/by-name/en/envypn-font/package.nix
+++ b/pkgs/by-name/en/envypn-font/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/go/gohufont/package.nix b/pkgs/by-name/go/gohufont/package.nix
index 8f16374282d8..3fb978358b13 100644
--- a/pkgs/by-name/go/gohufont/package.nix
+++ b/pkgs/by-name/go/gohufont/package.nix
@@ -6,6 +6,7 @@
   bdf2psf,
   bdftopcf,
   libfaketime,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -23,7 +24,7 @@ stdenv.mkDerivation {
     xorg.mkfontscale
     bdf2psf
     bdftopcf
-    xorg.fonttosfnt
+    fonttosfnt
     libfaketime
   ];
 
diff --git a/pkgs/by-name/si/siji/package.nix b/pkgs/by-name/si/siji/package.nix
index ce144d22d0e8..d901a67070d2 100644
--- a/pkgs/by-name/si/siji/package.nix
+++ b/pkgs/by-name/si/siji/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -19,7 +20,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/uc/ucs-fonts/package.nix b/pkgs/by-name/uc/ucs-fonts/package.nix
index f1908ed4c39c..4f28b74d12f6 100644
--- a/pkgs/by-name/uc/ucs-fonts/package.nix
+++ b/pkgs/by-name/uc/ucs-fonts/package.nix
@@ -5,6 +5,7 @@
   bdftopcf,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -31,7 +32,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     bdftopcf
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index 021ed73ccc3a..51c1299f6c87 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -7,6 +7,7 @@
   bdftopcf,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -20,7 +21,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     bdftopcf
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index c8d96f349836..7e3c2518f99f 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   xorg,
   libfaketime,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/uw/uw-ttyp0/package.nix b/pkgs/by-name/uw/uw-ttyp0/package.nix
index 18405b0b978e..e85b16cb5353 100644
--- a/pkgs/by-name/uw/uw-ttyp0/package.nix
+++ b/pkgs/by-name/uw/uw-ttyp0/package.nix
@@ -6,6 +6,7 @@
   bdftopcf,
   bdf2psf,
   xorg,
+  fonttosfnt,
   targetsDat ? null,
   variantsDat ? null,
 }:
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
     perl
     bdftopcf
     bdf2psf
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontdir
   ];
 
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index b7faf27f8604..2d2422626d5a 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -35,7 +35,6 @@
   font-screen-cyrillic,
   font-sony-misc,
   font-sun-misc,
-  fonttosfnt,
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
@@ -210,7 +209,6 @@
 self: with self; {
 
   inherit
-    fonttosfnt
     gccmakedep
     iceauth
     ico
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b72339984072..4bf7f461f715 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -109,6 +109,7 @@ self: super:
   editres = lib.warnOnInstantiate "editres has been removed from xorg namespace, use pkgs.editres instead" pkgs.editres; # added 2026-01-10
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
   libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
+  fonttosfnt = lib.warnOnInstantiate "fonttosfnt has been removed from xorg namespace, use pkgs.fonttosfnt instead" pkgs.fonttosfnt; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
     The Xorg GLINT/Permedia video driver has been broken since xorg 21.
