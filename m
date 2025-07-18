From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chessx: refactor package definitions
Date: Fri, 18 Jul 2025 13:56:28 +0000
Message-ID: <426392.patch.5a8ca113bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <426392@nixpkgs.nixlore.dev>
References: <426392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426392/commits/5a8ca113bfb87dd4969f1e20f8283f3d8fe84458
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chessx/package.nix | 45 +++++++++++++++---------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ch/chessx/package.nix b/pkgs/by-name/ch/chessx/package.nix
index e76cccc68532..94d6f8c7c8fe 100644
--- a/pkgs/by-name/ch/chessx/package.nix
+++ b/pkgs/by-name/ch/chessx/package.nix
@@ -3,14 +3,9 @@
   lib,
   pkg-config,
   zlib,
-  qtbase,
-  qtsvg,
-  qttools,
-  qtmultimedia,
-  qmake,
   fetchpatch,
   fetchurl,
-  wrapQtAppsHook,
+  libsForQt5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,19 +17,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-76YOe1WpB+vdEoEKGTHeaWJLpCVE4RoyYu1WLy3Dxhg=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    wrapQtAppsHook
-  ];
+  nativeBuildInputs =
+    [
+      pkg-config
+    ]
+    ++ (with libsForQt5; [
+      qmake
+      wrapQtAppsHook
+    ]);
 
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    qttools
-    zlib
-  ];
+  buildInputs =
+    [
+      zlib
+    ]
+    ++ (with libsForQt5; [
+      qtbase
+      qtmultimedia
+      qtsvg
+      qttools
+    ]);
 
   patches =
     # needed to backport patches to successfully build, due to broken release
@@ -63,12 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://chessx.sourceforge.io/";
     description = "Browse and analyse chess games";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ luispedro ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ luispedro ];
+    platforms = lib.platforms.linux;
     mainProgram = "chessx";
   };
 })
