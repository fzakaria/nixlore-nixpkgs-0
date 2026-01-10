From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] treewide: rename all references to xorg.mkfontscale to mkfontscale
Date: Sat, 10 Jan 2026 21:51:20 +0000
Message-ID: <478832.patch.f2e0fbf0377c@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/f2e0fbf0377cd6c4e45d0238b17cc0b1242203c2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/config/fonts/fontdir.nix    | 5 +++--
 pkgs/by-name/an/anakron/package.nix       | 4 ++--
 pkgs/by-name/ch/cherry/package.nix        | 4 ++--
 pkgs/by-name/cl/clearlyU/package.nix      | 4 ++--
 pkgs/by-name/cr/creep/package.nix         | 4 ++--
 pkgs/by-name/di/dina-font/package.nix     | 4 ++--
 pkgs/by-name/ef/efont-unicode/package.nix | 4 ++--
 pkgs/by-name/en/envypn-font/package.nix   | 4 ++--
 pkgs/by-name/go/gohufont/package.nix      | 4 ++--
 pkgs/by-name/ki/kirsch/package.nix        | 4 ++--
 pkgs/by-name/pr/profont/package.nix       | 4 ++--
 pkgs/by-name/si/siji/package.nix          | 4 ++--
 pkgs/by-name/sp/spleen/package.nix        | 4 ++--
 pkgs/by-name/ta/tamsyn/package.nix        | 4 ++--
 pkgs/by-name/ta/tamzen/package.nix        | 4 ++--
 pkgs/by-name/te/terminus_font/package.nix | 4 ++--
 pkgs/by-name/uc/ucs-fonts/package.nix     | 4 ++--
 pkgs/by-name/un/uni-vga/package.nix       | 4 ++--
 pkgs/by-name/un/unifont/package.nix       | 4 ++--
 pkgs/by-name/uw/uw-ttyp0/package.nix      | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix       | 4 ++--
 21 files changed, 43 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index 3bfedde1eca0..e0a575fe014d 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -13,14 +13,15 @@ let
       runCommand,
       gzip,
       xorg,
+      mkfontscale,
     }:
     runCommand "X11-fonts"
       {
         preferLocalBuild = true;
         nativeBuildInputs = [
           gzip
-          xorg.mkfontscale
-          xorg.mkfontscale
+          mkfontscale
+          mkfontscale
         ];
       }
       ''
diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
index 5cd737856512..6dc0b8e4c45f 100644
--- a/pkgs/by-name/an/anakron/package.nix
+++ b/pkgs/by-name/an/anakron/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
-  xorg,
+  mkfontscale,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-l4MA3OsMnqPIBWKx3ZO5XnxjE0gnIGyAtsZe2z/9zrw=";
   };
 
-  nativeBuildInputs = [ xorg.mkfontscale ];
+  nativeBuildInputs = [ mkfontscale ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ch/cherry/package.nix b/pkgs/by-name/ch/cherry/package.nix
index 4b233b4ee62a..ee5f2613e8f3 100644
--- a/pkgs/by-name/ch/cherry/package.nix
+++ b/pkgs/by-name/ch/cherry/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/cl/clearlyU/package.nix b/pkgs/by-name/cl/clearlyU/package.nix
index 5d7e33445a99..7198b1393830 100644
--- a/pkgs/by-name/cl/clearlyU/package.nix
+++ b/pkgs/by-name/cl/clearlyU/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  xorg,
+  mkfontscale,
   fonttosfnt,
   libfaketime,
 }:
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
     libfaketime
   ];
 
diff --git a/pkgs/by-name/cr/creep/package.nix b/pkgs/by-name/cr/creep/package.nix
index c413d25c5896..06cab50ef7ad 100644
--- a/pkgs/by-name/cr/creep/package.nix
+++ b/pkgs/by-name/cr/creep/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/di/dina-font/package.nix b/pkgs/by-name/di/dina-font/package.nix
index 312c887f8d0d..269db69affa6 100644
--- a/pkgs/by-name/di/dina-font/package.nix
+++ b/pkgs/by-name/di/dina-font/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   fontforge,
   bdftopcf,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     fontforge
     bdftopcf
-    xorg.mkfontscale
+    mkfontscale
     fonttosfnt
   ];
 
diff --git a/pkgs/by-name/ef/efont-unicode/package.nix b/pkgs/by-name/ef/efont-unicode/package.nix
index d8aed199c6e8..8fc8a4c71f53 100644
--- a/pkgs/by-name/ef/efont-unicode/package.nix
+++ b/pkgs/by-name/ef/efont-unicode/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
   bdftopcf,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     libfaketime
     bdftopcf
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/en/envypn-font/package.nix b/pkgs/by-name/en/envypn-font/package.nix
index 7109a25a4339..991c27d9b2e6 100644
--- a/pkgs/by-name/en/envypn-font/package.nix
+++ b/pkgs/by-name/en/envypn-font/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/go/gohufont/package.nix b/pkgs/by-name/go/gohufont/package.nix
index fc614920df94..ca646bc54a47 100644
--- a/pkgs/by-name/go/gohufont/package.nix
+++ b/pkgs/by-name/go/gohufont/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  xorg,
+  mkfontscale,
   fonttosfnt,
   bdf2psf,
   bdftopcf,
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    xorg.mkfontscale
+    mkfontscale
     bdf2psf
     bdftopcf
     fonttosfnt
diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
index e4a70e92ff86..7999eeb34d0b 100644
--- a/pkgs/by-name/ki/kirsch/package.nix
+++ b/pkgs/by-name/ki/kirsch/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
-  xorg,
+  mkfontscale,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-olm6Q6xcfSEeWXToAs/kse9QNH8k87i8vaPblU6ICnk=";
   };
 
-  nativeBuildInputs = [ xorg.mkfontscale ];
+  nativeBuildInputs = [ mkfontscale ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/pr/profont/package.nix b/pkgs/by-name/pr/profont/package.nix
index 92cc650efcf9..a21877cf9ca4 100644
--- a/pkgs/by-name/pr/profont/package.nix
+++ b/pkgs/by-name/pr/profont/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchzip,
-  xorg,
+  mkfontscale,
 }:
 
 stdenv.mkDerivation {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ xorg.mkfontscale ];
+  nativeBuildInputs = [ mkfontscale ];
 
   installPhase = ''
     mkdir -p "$out/share/fonts/misc"
diff --git a/pkgs/by-name/si/siji/package.nix b/pkgs/by-name/si/siji/package.nix
index d901a67070d2..288b7e8446df 100644
--- a/pkgs/by-name/si/siji/package.nix
+++ b/pkgs/by-name/si/siji/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/sp/spleen/package.nix b/pkgs/by-name/sp/spleen/package.nix
index eadf8cfa3791..51a925edc585 100644
--- a/pkgs/by-name/sp/spleen/package.nix
+++ b/pkgs/by-name/sp/spleen/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  xorg,
+  mkfontscale,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-i0fFbxpuuFj7z540UwVXQEsC+7NFXjjmT7hEc/0MNy8=";
   };
 
-  nativeBuildInputs = [ xorg.mkfontscale ];
+  nativeBuildInputs = [ mkfontscale ];
 
   dontBuild = true;
 
diff --git a/pkgs/by-name/ta/tamsyn/package.nix b/pkgs/by-name/ta/tamsyn/package.nix
index a8019b47d0de..a857176ee1a8 100644
--- a/pkgs/by-name/ta/tamsyn/package.nix
+++ b/pkgs/by-name/ta/tamsyn/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   fontforge,
-  xorg,
+  mkfontscale,
 }:
 
 let
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     fontforge
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/ta/tamzen/package.nix b/pkgs/by-name/ta/tamzen/package.nix
index dbec84fbc981..260e180a2a1c 100644
--- a/pkgs/by-name/ta/tamzen/package.nix
+++ b/pkgs/by-name/ta/tamzen/package.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  xorg,
+  mkfontscale,
   lib,
   stdenv,
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-W5Wqsm5rpzzcbJl2lv6ORAznaAwLcmJ2S6Qo2zIoq9I=";
   };
 
-  nativeBuildInputs = [ xorg.mkfontscale ];
+  nativeBuildInputs = [ mkfontscale ];
 
   installPhase = ''
     install -m 644 -D otb/*.otb pcf/*.pcf -t "$out/share/fonts/misc"
diff --git a/pkgs/by-name/te/terminus_font/package.nix b/pkgs/by-name/te/terminus_font/package.nix
index 93edf50f5087..ea13086732e9 100644
--- a/pkgs/by-name/te/terminus_font/package.nix
+++ b/pkgs/by-name/te/terminus_font/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   python3,
   bdftopcf,
-  xorg,
+  mkfontscale,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     python3
     bdftopcf
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/uc/ucs-fonts/package.nix b/pkgs/by-name/uc/ucs-fonts/package.nix
index 4f28b74d12f6..5ea323440107 100644
--- a/pkgs/by-name/uc/ucs-fonts/package.nix
+++ b/pkgs/by-name/uc/ucs-fonts/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   bdftopcf,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     bdftopcf
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index 51c1299f6c87..a2b8a12da10f 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -6,7 +6,7 @@
   kbd,
   bdftopcf,
   libfaketime,
-  xorg,
+  mkfontscale,
   fonttosfnt,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     bdftopcf
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     perl
diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index 635df43d4a8c..910d12abca5a 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  xorg,
+  mkfontscale,
   fonttosfnt,
   libfaketime,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     libfaketime
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   dontUnpack = true;
diff --git a/pkgs/by-name/uw/uw-ttyp0/package.nix b/pkgs/by-name/uw/uw-ttyp0/package.nix
index c8ff443d3f71..1822608048a9 100644
--- a/pkgs/by-name/uw/uw-ttyp0/package.nix
+++ b/pkgs/by-name/uw/uw-ttyp0/package.nix
@@ -5,7 +5,7 @@
   perl,
   bdftopcf,
   bdf2psf,
-  xorg,
+  mkfontscale,
   fonttosfnt,
   targetsDat ? null,
   variantsDat ? null,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     bdftopcf
     bdf2psf
     fonttosfnt
-    xorg.mkfontscale
+    mkfontscale
   ];
 
   # configure sizes, encodings and variants
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 0a73ec652fb3..a430f4fc8f49 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -128,8 +128,8 @@ let
     lndir
     luit
     makedepend
-    xorg.mkfontscale
-    xorg.mkfontscale
+    mkfontscale
+    mkfontscale
     xorg.sessreg
     xorg.setxkbmap
     xorg.smproxy
