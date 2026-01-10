From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] treewide: rename all references to xorg.xcursorgen to xcursorgen
Date: Sat, 10 Jan 2026 21:51:30 +0000
Message-ID: <478832.patch.0a535c92ea28@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/0a535c92ea2840c814056c63a8899e003232e78e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/or/oreo-cursors-plus/package.nix | 4 ++--
 pkgs/by-name/ta/tau-hydrogen/package.nix      | 4 ++--
 pkgs/by-name/va/vanilla-dmz/package.nix       | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix           | 3 ++-
 4 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
index 4dc565c2c300..a60a55364d42 100644
--- a/pkgs/by-name/or/oreo-cursors-plus/package.nix
+++ b/pkgs/by-name/or/oreo-cursors-plus/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   ruby,
   inkscape,
-  xorg,
+  xcursorgen,
   writeText,
   cursorsConf ? null, # If set to a string, overwrites contents of './cursors.conf'
 }:
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation {
   nativeBuildInputs = lib.optionals (cursorsConf != null) [
     ruby
     inkscape
-    xorg.xcursorgen
+    xcursorgen
   ];
 
   # './cursors.conf' contains definitions of cursor variations to generate.
diff --git a/pkgs/by-name/ta/tau-hydrogen/package.nix b/pkgs/by-name/ta/tau-hydrogen/package.nix
index dcbb912ca118..e4fbc333a48e 100644
--- a/pkgs/by-name/ta/tau-hydrogen/package.nix
+++ b/pkgs/by-name/ta/tau-hydrogen/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   librsvg,
-  xorg,
+  xcursorgen,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     librsvg
-    xorg.xcursorgen
+    xcursorgen
   ];
 
   meta = {
diff --git a/pkgs/by-name/va/vanilla-dmz/package.nix b/pkgs/by-name/va/vanilla-dmz/package.nix
index eb728e3877df..e7097a329208 100644
--- a/pkgs/by-name/va/vanilla-dmz/package.nix
+++ b/pkgs/by-name/va/vanilla-dmz/package.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
-  xorg,
+  xcursorgen,
   hicolor-icon-theme,
 }:
 
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
   };
 
   buildInputs = [
-    xorg.xcursorgen
+    xcursorgen
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 4428e4b2e97c..6fe3c272d74c 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xcursorgen,
   xcmsdb,
   xclock,
   xbacklight,
@@ -147,7 +148,7 @@ let
     xbacklight
     xclock
     xcmsdb
-    xorg.xcursorgen
+    xcursorgen
     xorg.xdm
     xorg.xdpyinfo
     xorg.xdriinfo
