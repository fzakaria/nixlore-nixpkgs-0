From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop foo-dogsquared
Date: Sat, 20 Dec 2025 20:25:29 +0000
Message-ID: <472804.patch.c576d8ad13b3@nixpkgs.nixlore.dev>
In-Reply-To: <472804@nixpkgs.nixlore.dev>
References: <472804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472804/commits/c576d8ad13b31e436fa76143dc7d5f932970006d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 8 --------
 nixos/modules/services/misc/guix/default.nix              | 2 +-
 nixos/tests/guix/basic.nix                                | 2 +-
 nixos/tests/guix/publish.nix                              | 2 +-
 pkgs/by-name/ag/ags/package.nix                           | 1 -
 pkgs/by-name/ag/ags_1/package.nix                         | 1 -
 pkgs/by-name/de/decker/package.nix                        | 2 +-
 pkgs/by-name/di/disarchive/package.nix                    | 2 +-
 pkgs/by-name/ea/eartag/package.nix                        | 2 +-
 pkgs/by-name/em/emblem/package.nix                        | 4 +---
 pkgs/by-name/em/emulsion-palette/package.nix              | 2 +-
 pkgs/by-name/fl/flowtime/package.nix                      | 1 -
 pkgs/by-name/gh/gh-screensaver/package.nix                | 2 +-
 pkgs/by-name/gn/gnome-extension-manager/package.nix       | 2 +-
 pkgs/by-name/gn/gnome-frog/package.nix                    | 2 +-
 pkgs/by-name/gu/guile-avahi/package.nix                   | 2 +-
 pkgs/by-name/gu/guile-gnutls/package.nix                  | 2 +-
 pkgs/by-name/gu/guile-lib/package.nix                     | 4 +---
 pkgs/by-name/gu/guile-lzlib/package.nix                   | 2 +-
 pkgs/by-name/gu/guile-lzma/package.nix                    | 2 +-
 pkgs/by-name/gu/guile-quickcheck/package.nix              | 2 +-
 pkgs/by-name/gu/guile-semver/package.nix                  | 2 +-
 pkgs/by-name/gu/guile-ssh/package.nix                     | 1 -
 pkgs/by-name/gu/guile-zlib/package.nix                    | 2 +-
 pkgs/by-name/gu/guile-zstd/package.nix                    | 2 +-
 pkgs/by-name/gu/guix/package.nix                          | 1 -
 pkgs/by-name/ha/halftone/package.nix                      | 2 +-
 pkgs/by-name/ic/ictree/package.nix                        | 2 +-
 pkgs/by-name/li/license-cli/package.nix                   | 2 +-
 pkgs/by-name/ma/matcha-rss-digest/package.nix             | 2 +-
 pkgs/by-name/mo/moor/package.nix                          | 1 -
 pkgs/by-name/ni/niri/package.nix                          | 1 -
 pkgs/by-name/te/text-engine/package.nix                   | 2 +-
 pkgs/by-name/va/vale-ls/package.nix                       | 1 -
 pkgs/by-name/vi/vipsdisp/package.nix                      | 2 +-
 pkgs/by-name/wa/warp/package.nix                          | 1 -
 pkgs/by-name/ym/ymuse/package.nix                         | 2 +-
 .../python-modules/material-color-utilities/default.nix   | 2 +-
 38 files changed, 28 insertions(+), 49 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d5bb1f419f0c..b4456786f4b4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8822,14 +8822,6 @@
     name = "Fausto Núñez Alberro";
     keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
   };
-  foo-dogsquared = {
-    email = "foodogsquared@foodogsquared.one";
-    github = "foo-dogsquared";
-    githubId = 34962634;
-    matrix = "@foodogsquared:matrix.org";
-    name = "Gabriel Arazas";
-    keys = [ { fingerprint = "DDD7 D0BD 602E 564B AA04  FC35 1431 0D91 4115 2B92"; } ];
-  };
   fooker = {
     email = "fooker@lab.sh";
     github = "fooker";
diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 501760ab0533..b447dfe31cf7 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -65,7 +65,7 @@ let
   '';
 in
 {
-  meta.maintainers = with lib.maintainers; [ foo-dogsquared ];
+  meta.maintainers = [ ];
 
   options.services.guix = with lib; {
     enable = mkEnableOption "Guix build daemon service";
diff --git a/nixos/tests/guix/basic.nix b/nixos/tests/guix/basic.nix
index 14eb3ca8df48..209634b1256d 100644
--- a/nixos/tests/guix/basic.nix
+++ b/nixos/tests/guix/basic.nix
@@ -9,7 +9,7 @@ import ../make-test-python.nix (
   { lib, pkgs, ... }:
   {
     name = "guix-basic";
-    meta.maintainers = with lib.maintainers; [ foo-dogsquared ];
+    meta.maintainers = [ ];
 
     nodes.machine =
       { config, ... }:
diff --git a/nixos/tests/guix/publish.nix b/nixos/tests/guix/publish.nix
index 95445dd00949..1b631ea94c14 100644
--- a/nixos/tests/guix/publish.nix
+++ b/nixos/tests/guix/publish.nix
@@ -11,7 +11,7 @@ import ../make-test-python.nix (
   {
     name = "guix-publish";
 
-    meta.maintainers = with lib.maintainers; [ foo-dogsquared ];
+    meta.maintainers = [ ];
 
     nodes =
       let
diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
index 6ac4c9ed8e7a..55a8af279831 100644
--- a/pkgs/by-name/ag/ags/package.nix
+++ b/pkgs/by-name/ag/ags/package.nix
@@ -106,7 +106,6 @@ buildGoModule rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       PerchunPak
-      foo-dogsquared
       johnrtitor
     ];
     mainProgram = "ags";
diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
index 8a652890c3b3..c2c53e7ac99e 100644
--- a/pkgs/by-name/ag/ags_1/package.nix
+++ b/pkgs/by-name/ag/ags_1/package.nix
@@ -76,7 +76,6 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/Aylur/ags/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      foo-dogsquared
       johnrtitor
     ];
     mainProgram = "ags";
diff --git a/pkgs/by-name/de/decker/package.nix b/pkgs/by-name/de/decker/package.nix
index c9426eb061a9..3c97c6768ed4 100644
--- a/pkgs/by-name/de/decker/package.nix
+++ b/pkgs/by-name/de/decker/package.nix
@@ -81,6 +81,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     mainProgram = "decker";
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/di/disarchive/package.nix b/pkgs/by-name/di/disarchive/package.nix
index 9ee6272b4375..598a47d1e6e6 100644
--- a/pkgs/by-name/di/disarchive/package.nix
+++ b/pkgs/by-name/di/disarchive/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     homepage = "https://ngyro.com/software/disarchive.html";
     license = lib.licenses.gpl3Plus;
     mainProgram = "disarchive";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
index 5b6b1e6f705d..57f45d8cc684 100644
--- a/pkgs/by-name/ea/eartag/package.nix
+++ b/pkgs/by-name/ea/eartag/package.nix
@@ -91,7 +91,7 @@ python3Packages.buildPythonApplication rec {
     # being incorrectly identified as unfree software.
     license = lib.licenses.mit;
     mainProgram = "eartag";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome-circle ];
   };
 }
diff --git a/pkgs/by-name/em/emblem/package.nix b/pkgs/by-name/em/emblem/package.nix
index de58a4f98b41..37c545306432 100644
--- a/pkgs/by-name/em/emblem/package.nix
+++ b/pkgs/by-name/em/emblem/package.nix
@@ -67,9 +67,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/World/design/emblem";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      foo-dogsquared
-    ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome-circle ];
   };
 }
diff --git a/pkgs/by-name/em/emulsion-palette/package.nix b/pkgs/by-name/em/emulsion-palette/package.nix
index 0aad543a0d8f..e9b90da1dbbe 100644
--- a/pkgs/by-name/em/emulsion-palette/package.nix
+++ b/pkgs/by-name/em/emulsion-palette/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/lainsce/emulsion";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/fl/flowtime/package.nix b/pkgs/by-name/fl/flowtime/package.nix
index c44b72dd8a82..01d6a9b28d10 100644
--- a/pkgs/by-name/fl/flowtime/package.nix
+++ b/pkgs/by-name/fl/flowtime/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Diego-Ivan/Flowtime";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      foo-dogsquared
       pokon548
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/gh/gh-screensaver/package.nix b/pkgs/by-name/gh/gh-screensaver/package.nix
index aa3642f0244a..d044a3e6cdfc 100644
--- a/pkgs/by-name/gh/gh-screensaver/package.nix
+++ b/pkgs/by-name/gh/gh-screensaver/package.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
     description = "gh extension with animated terminal screensavers";
     homepage = "https://github.com/vilmibm/gh-screensaver";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     mainProgram = "gh-screensaver";
   };
 }
diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index 5278b20e2513..b3927611775b 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "extension-manager";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/gn/gnome-frog/package.nix b/pkgs/by-name/gn/gnome-frog/package.nix
index c2d02c603f2e..cca5e1348415 100644
--- a/pkgs/by-name/gn/gnome-frog/package.nix
+++ b/pkgs/by-name/gn/gnome-frog/package.nix
@@ -93,7 +93,7 @@ python3Packages.buildPythonApplication rec {
     description = "Intuitive text extraction tool (OCR) for GNOME desktop";
     license = lib.licenses.mit;
     mainProgram = "frog";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/gu/guile-avahi/package.nix b/pkgs/by-name/gu/guile-avahi/package.nix
index 2eec96809db5..ff847a50f5bf 100644
--- a/pkgs/by-name/gu/guile-avahi/package.nix
+++ b/pkgs/by-name/gu/guile-avahi/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     description = "Bindings to Avahi for GNU Guile";
     homepage = "https://www.nongnu.org/guile-avahi/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
index e148619eea46..ccf83b132745 100644
--- a/pkgs/by-name/gu/guile-gnutls/package.nix
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/gnutls/guile/";
     description = "Guile bindings for GnuTLS library";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-lib/package.nix b/pkgs/by-name/gu/guile-lib/package.nix
index ccee2c8ff924..5a75dc4f77af 100644
--- a/pkgs/by-name/gu/guile-lib/package.nix
+++ b/pkgs/by-name/gu/guile-lib/package.nix
@@ -60,9 +60,7 @@ stdenv.mkDerivation rec {
       for Guile".
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      foo-dogsquared
-    ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-lzlib/package.nix b/pkgs/by-name/gu/guile-lzlib/package.nix
index d619818a1468..32eb144609f4 100644
--- a/pkgs/by-name/gu/guile-lzlib/package.nix
+++ b/pkgs/by-name/gu/guile-lzlib/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     description = "GNU Guile library providing bindings to lzlib";
     homepage = "https://notabug.org/guile-lzlib/guile-lzlib";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-lzma/package.nix b/pkgs/by-name/gu/guile-lzma/package.nix
index 43281d2f632e..c1a214795cc3 100644
--- a/pkgs/by-name/gu/guile-lzma/package.nix
+++ b/pkgs/by-name/gu/guile-lzma/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     homepage = "https://ngyro.com/software/guile-lzma.html";
     description = "Guile wrapper for lzma library";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-quickcheck/package.nix b/pkgs/by-name/gu/guile-quickcheck/package.nix
index ba6498339cc6..bb52f836238c 100644
--- a/pkgs/by-name/gu/guile-quickcheck/package.nix
+++ b/pkgs/by-name/gu/guile-quickcheck/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     homepage = "https://ngyro.com/software/guile-quickcheck.html";
     description = "Guile library providing tools for randomized, property-based testing";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-semver/package.nix b/pkgs/by-name/gu/guile-semver/package.nix
index 3d0a9be15700..c3d39b672ce6 100644
--- a/pkgs/by-name/gu/guile-semver/package.nix
+++ b/pkgs/by-name/gu/guile-semver/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     description = "GNU Guile library implementing Semantic Versioning 2.0.0";
     homepage = "https://ngyro.com/software/guile-semver.html";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
index e41dfa429c8b..093e374c2e5e 100644
--- a/pkgs/by-name/gu/guile-ssh/package.nix
+++ b/pkgs/by-name/gu/guile-ssh/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       ethancedwards8
-      foo-dogsquared
     ];
     platforms = guile.meta.platforms;
   };
diff --git a/pkgs/by-name/gu/guile-zlib/package.nix b/pkgs/by-name/gu/guile-zlib/package.nix
index d8830d963e56..1d7110610736 100644
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     description = "GNU Guile library providing bindings to zlib";
     homepage = "https://notabug.org/guile-zlib/guile-zlib";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guile-zstd/package.nix b/pkgs/by-name/gu/guile-zstd/package.nix
index 8478f8924ac7..403430708abd 100644
--- a/pkgs/by-name/gu/guile-zstd/package.nix
+++ b/pkgs/by-name/gu/guile-zstd/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     description = "GNU Guile library providing bindings to zstd";
     homepage = "https://notabug.org/guile-zstd/guile-zstd";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = guile.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index 3451676d931b..1ad8a6d73a7e 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -166,7 +166,6 @@ stdenv.mkDerivation rec {
     mainProgram = "guix";
     maintainers = with lib.maintainers; [
       cafkafk
-      foo-dogsquared
       hpfr
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ha/halftone/package.nix b/pkgs/by-name/ha/halftone/package.nix
index df73270cedc2..a7771a4571d3 100644
--- a/pkgs/by-name/ha/halftone/package.nix
+++ b/pkgs/by-name/ha/halftone/package.nix
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple app for giving images that pixel-art style";
     license = lib.licenses.gpl3Plus;
     mainProgram = "halftone";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ic/ictree/package.nix b/pkgs/by-name/ic/ictree/package.nix
index b0a64f7bedbe..83088602f18f 100644
--- a/pkgs/by-name/ic/ictree/package.nix
+++ b/pkgs/by-name/ic/ictree/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "Like tree but interactive";
     homepage = "https://github.com/NikitaIvanovV/ictree";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     mainProgram = "ictree";
   };
 }
diff --git a/pkgs/by-name/li/license-cli/package.nix b/pkgs/by-name/li/license-cli/package.nix
index 1e5b58dce8c3..2cc73878ef67 100644
--- a/pkgs/by-name/li/license-cli/package.nix
+++ b/pkgs/by-name/li/license-cli/package.nix
@@ -60,6 +60,6 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line tool to easily add license to your project";
     license = lib.licenses.mpl20;
     mainProgram = "license";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ma/matcha-rss-digest/package.nix b/pkgs/by-name/ma/matcha-rss-digest/package.nix
index b9fdfbdbc1fd..a55fe972bb94 100644
--- a/pkgs/by-name/ma/matcha-rss-digest/package.nix
+++ b/pkgs/by-name/ma/matcha-rss-digest/package.nix
@@ -22,6 +22,6 @@ buildGoModule rec {
     description = "Daily digest generator from a list of RSS feeds";
     license = lib.licenses.mit;
     mainProgram = "matcha";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 22f2bd1c46df..e6dd2c50332d 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -49,7 +49,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.bsd2WithViews;
     mainProgram = "moor";
     maintainers = with lib.maintainers; [
-      foo-dogsquared
       getchoo
       zowoq
     ];
diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 7065763688e0..88298d8da92e 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -138,7 +138,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/YaLTeR/niri/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      foo-dogsquared
       sodiboo
       getchoo
     ];
diff --git a/pkgs/by-name/te/text-engine/package.nix b/pkgs/by-name/te/text-engine/package.nix
index e2b4eb6418e4..e2fdd094de4f 100644
--- a/pkgs/by-name/te/text-engine/package.nix
+++ b/pkgs/by-name/te/text-engine/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation {
       mpl20
       lgpl21Plus
     ];
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index 675e1e16c3fd..c8c902dd550f 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "vale-ls";
     maintainers = with lib.maintainers; [
-      foo-dogsquared
       jansol
     ];
   };
diff --git a/pkgs/by-name/vi/vipsdisp/package.nix b/pkgs/by-name/vi/vipsdisp/package.nix
index 9a162ed5cc63..c80ebb2ebc05 100644
--- a/pkgs/by-name/vi/vipsdisp/package.nix
+++ b/pkgs/by-name/vi/vipsdisp/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     description = "Tiny image viewer with libvips";
     license = lib.licenses.mit;
     mainProgram = "vipsdisp";
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index ddcededf9237..351be9690f7a 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       dotlambda
-      foo-dogsquared
     ];
     teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/ym/ymuse/package.nix b/pkgs/by-name/ym/ymuse/package.nix
index 79d2aa9645e4..0834cc622f26 100644
--- a/pkgs/by-name/ym/ymuse/package.nix
+++ b/pkgs/by-name/ym/ymuse/package.nix
@@ -68,7 +68,7 @@ buildGoModule rec {
     homepage = "https://yktoo.com/en/software/ymuse/";
     description = "GTK client for Music Player Daemon (MPD)";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
     mainProgram = "ymuse";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
index 38d4c63fcfaa..21c9c68745af 100644
--- a/pkgs/development/python-modules/material-color-utilities/default.nix
+++ b/pkgs/development/python-modules/material-color-utilities/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/material_color_utilities_python";
     description = "Python port of material_color_utilities used for Material You colors";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    maintainers = [ ];
   };
 }
