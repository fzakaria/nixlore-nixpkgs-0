From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] subtitlecomposer: build with Qt6
Date: Sun, 26 Apr 2026 12:57:11 +0000
Message-ID: <513691.patch.b41d2f0bb2f0@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/b41d2f0bb2f0a3587911ef871481ae0e3701755f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subtitlecomposer/package.nix | 22 +++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
index e725df5c9e34..91c8ca2e58c0 100644
--- a/pkgs/by-name/su/subtitlecomposer/package.nix
+++ b/pkgs/by-name/su/subtitlecomposer/package.nix
@@ -2,11 +2,12 @@
   lib,
   fetchFromGitLab,
   cmake,
-  extra-cmake-modules,
-  ffmpeg_6,
+  pkg-config,
+  ffmpeg_7,
   openal,
   stdenv,
-  libsForQt5,
+  qt6,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,16 +22,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zGbI960NerlOEUvhOLm+lEJdbhj8VFUfm8pkOYGRcGw=";
   };
 
+  cmakeFlags = [
+    "-DQT_MAJOR_VERSION=6"
+    "-DQT_FIND_PRIVATE_MODULES=ON"
+  ];
+
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
+    kdePackages.extra-cmake-modules
+    pkg-config
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
-    ffmpeg_6
+    ffmpeg_7
     openal
+    qt6.qt5compat
   ]
-  ++ (with libsForQt5; [
+  ++ (with kdePackages; [
     kcodecs
     kconfig
     kconfigwidgets
