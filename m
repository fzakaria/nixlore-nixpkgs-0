From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercollider: 3.13.1 -> 3.14.0
Date: Mon, 17 Nov 2025 12:35:47 +0000
Message-ID: <462565.patch.b4e637a46cc4@nixpkgs.nixlore.dev>
In-Reply-To: <462565@nixpkgs.nixlore.dev>
References: <462565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462565/commits/b4e637a46cc4c9b4d03943fdf6b6db5bf9b0f4fa
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable qt6 for native wayland support
---
 .../interpreters/supercollider/default.nix    | 26 +++++--------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 9fc4e5f1d309..5fb3eac47341 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  mkDerivation,
-  fetchpatch,
   fetchurl,
   cmake,
   runtimeShell,
@@ -13,7 +11,7 @@
   fftw,
   curl,
   gcc,
-  libsForQt5,
+  wrapQtAppsHook,
   libXt,
   qtbase,
   qttools,
@@ -30,28 +28,17 @@
   withWebengine ? false, # vulnerable, so disabled by default
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "supercollider";
-  version = "3.13.1";
+  version = "3.14.0";
 
   src = fetchurl {
     url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+    sha256 = "sha256-q3EOhDdvXAgskvzqdGW4XTdZNPPafe7Vg0V6CkiwqRg=";
   };
 
-  patches = [
-    # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
-    ./supercollider-3.12.0-env-dirs.patch
-
-    # Fixes the build with CMake 4
-    (fetchpatch {
-      url = "https://github.com/supercollider/supercollider/commit/7d1f3fbe54e122889489a2f60bbc6cd6bb3bce28.patch";
-      hash = "sha256-gyE0B2qTbj0ppbLlYTMa2ooY3FHzzIrdrpWYr81Hy1Y=";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
+    substituteInPlace common/sc_popen.cpp --replace-fail '/bin/sh' '${runtimeShell}'
   '';
 
   strictDeps = true;
@@ -60,7 +47,7 @@ mkDerivation rec {
     cmake
     pkg-config
     qttools
-    libsForQt5.wrapQtAppsHook
+    wrapQtAppsHook
   ]
   ++ lib.optionals useSCEL [ emacs ];
 
@@ -125,3 +112,4 @@ mkDerivation rec {
     platforms = platforms.linux;
   };
 }
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c71f9f91683a..7ce9faf5fc2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5907,7 +5907,7 @@ with pkgs;
     spidermonkey_140
     ;
 
-  supercollider = libsForQt5.callPackage ../development/interpreters/supercollider {
+  supercollider = qt6Packages.callPackage ../development/interpreters/supercollider {
     fftw = fftwSinglePrec;
   };
 
