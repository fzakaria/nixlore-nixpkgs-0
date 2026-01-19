From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reversal-icon-theme: fix options to reflect upstream updates
Date: Mon, 19 Jan 2026 19:40:51 +0000
Message-ID: <481735.patch.9bfeff3f4e89@nixpkgs.nixlore.dev>
In-Reply-To: <481735@nixpkgs.nixlore.dev>
References: <481735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481735/commits/9bfeff3f4e8935d958043a6dbc3a7ab141128fbc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `collorVariants` does not use a dash at the beginning anymore
- new color variant: `lightblue`
- `allColorvariants` has been removed
- to install all color variants, use the color variant `all`
---
 .../re/reversal-icon-theme/package.nix        | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index 489910d2f1d0..6d0d52b413f0 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -8,7 +8,6 @@
   hicolor-icon-theme,
   numix-icon-theme-circle,
   gitUpdater,
-  allColorVariants ? false,
   colorVariants ? [ ],
 }:
 
@@ -17,16 +16,18 @@ let
 in
 lib.checkListOfEnum "${pname}: color variants"
   [
-    "-blue"
-    "-red"
-    "-pink"
-    "-purple"
-    "-green"
-    "-orange"
-    "-brown"
-    "-grey"
-    "-black"
-    "-cyan"
+    "black"
+    "blue"
+    "brown"
+    "cyan"
+    "green"
+    "grey"
+    "lightblue"
+    "orange"
+    "pink"
+    "purple"
+    "red"
+    "all"
   ]
   colorVariants
 
@@ -73,7 +74,7 @@ lib.checkListOfEnum "${pname}: color variants"
       mkdir -p $out/share/icons
 
       name= ./install.sh \
-        ${if allColorVariants then "-a" else toString colorVariants} \
+        -t ${toString colorVariants} \
         -d $out/share/icons
 
       rm $out/share/icons/*/{AUTHORS,COPYING}
