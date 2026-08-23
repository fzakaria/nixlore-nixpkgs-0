From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Sun, 23 Aug 2026 10:20:04 +0000
Message-ID: <555707.patch.e697abd34cb6@nixpkgs.nixlore.dev>
In-Reply-To: <555707@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707/commits/e697abd34cb66d7ce4ef2cea78b4391d70c49edb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #553490. CloudCompare has not had a new official release for 2
years, despite having (at time of writing) 388 new commits to master.
---
 pkgs/by-name/cl/cloudcompare/package.nix | 39 ++++++++++++------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
index 28b69ee1ecee..cd8c5903fc3c 100644
--- a/pkgs/by-name/cl/cloudcompare/package.nix
+++ b/pkgs/by-name/cl/cloudcompare/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   makeDesktopItem,
   copyDesktopItems,
   cmake,
@@ -15,39 +14,35 @@
   laszip,
   mpfr,
   pcl,
-  libsForQt5,
+  qt6Packages,
   nixosTests,
   onetbb,
   xercesc,
   wrapGAppsHook3,
+  pkg-config,
+  libusb1,
+  hidapi,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cloudcompare";
-  version = "2.13.2";
+  version = "2.13.2-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "CloudCompare";
     repo = "CloudCompare";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a/0lf3Mt5ZpLFRM8jAoqZer8pY1ROgPRY4dPt34Bk3E=";
+    rev = "be1fdb0fd05ec42d6922d7f18b22aab71c168ad6";
+    hash = "sha256-dlB3d6AE8R5SjjVUHvYv3D4FjlOnEHHLoDexejwUp6U=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # https://github.com/CloudCompare/CloudCompare/pull/2208
-    (fetchpatch2 {
-      url = "https://github.com/CloudCompare/CloudCompare/commit/8e1c0562a7c19fd26ccd0c23bb05fb7c36980e0c.patch?full_index=1";
-      hash = "sha256-DARxLiRjcBJEo63o92ujjxBU42Y8CY2c7px8Y9UD5A4=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
+    copyDesktopItems
     eigen # header-only
+    pkg-config
+    qt6Packages.wrapQtAppsHook
     wrapGAppsHook3
-    copyDesktopItems
-    libsForQt5.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -57,12 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     gdal
     gmp
     laszip
+    libusb1 # required together with hidapi for 3D-mouse support
     mpfr
-    pcl
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-    libsForQt5.qttools
     onetbb
+    pcl
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    qt6Packages.qttools
     xercesc
   ];
 
@@ -123,7 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # fix file dialogs crashing on non-NixOS (and avoid double wrapping)
   preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    qtWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ hidapi ]}
+    )
   '';
 
   desktopItems = [
