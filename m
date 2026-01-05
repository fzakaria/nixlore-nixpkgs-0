From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/6]_{openrbg,openrgb-plugin-*}:_kdePackages_=E2=86=92_q?= =?utf-8?q?t6Packages?=
Date: Mon, 05 Jan 2026 16:08:34 +0000
Message-ID: <477198.patch.036bef9b1594@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198/commits/036bef9b159485bbe8a7dafd7cf2accc11a3c48c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/op/openrgb-plugin-effects/package.nix     | 10 +++++-----
 .../by-name/op/openrgb-plugin-hardwaresync/package.nix |  8 ++++----
 pkgs/by-name/op/openrgb/package.nix                    |  8 ++++----
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/op/openrgb-plugin-effects/package.nix b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
index 5d29b2e8901d..529bf06521f0 100644
--- a/pkgs/by-name/op/openrgb-plugin-effects/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
@@ -6,7 +6,7 @@
   glib,
   openal,
   pkg-config,
-  kdePackages,
+  qt6Packages,
   fetchpatch,
 }:
 
@@ -39,13 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    kdePackages.wrapQtAppsHook
-    kdePackages.qmake
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qmake
   ];
 
   buildInputs = [
-    kdePackages.qtbase
-    kdePackages.qt5compat
+    qt6Packages.qtbase
+    qt6Packages.qt5compat
     glib
     openal
   ];
diff --git a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
index a5677c591f9f..a9b3a26b5b83 100644
--- a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
@@ -7,7 +7,7 @@
   libgtop,
   lm_sensors,
   pkg-config,
-  kdePackages,
+  qt6Packages,
   fetchpatch,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    kdePackages.qtbase
+    qt6Packages.qtbase
     glib
     libgtop
     lm_sensors
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    kdePackages.qmake
-    kdePackages.wrapQtAppsHook
+    qt6Packages.qmake
+    qt6Packages.wrapQtAppsHook
   ];
 
   meta = {
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index ce3a74baa29f..4505f4cce73e 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -8,7 +8,7 @@
   coreutils,
   mbedtls,
   symlinkJoin,
-  kdePackages,
+  qt6Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
   ]
-  ++ (with kdePackages; [
+  ++ (with qt6Packages; [
     qmake
     wrapQtAppsHook
   ]);
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     hidapi
     mbedtls
   ]
-  ++ (with kdePackages; [
+  ++ (with qt6Packages; [
     qtbase
     qttools
     qtwayland
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qmakeFlags = [
-    "QT_TOOL.lrelease.binary=${lib.getDev kdePackages.qttools}/bin/lrelease"
+    "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
   ];
 
   passthru.withPlugins =
