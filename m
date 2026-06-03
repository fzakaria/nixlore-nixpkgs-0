From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] supercollider: 3.13.1 -> 3.14.1
Date: Wed, 03 Jun 2026 18:30:18 +0000
Message-ID: <527684.patch.1277abe2d647@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684/commits/1277abe2d647ee072002eff75b250e88d8f9daa9
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supercollider/supercollider/blob/3.14/CHANGELOG.md#3141-2025-11-23
---
 .../interpreters/supercollider/default.nix    | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index b1534f8c25aa..28cfcbcaa568 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -12,13 +12,9 @@
   fftw,
   curl,
   gcc,
-  libsForQt5,
+  qt6,
   libxt,
-  qtbase,
-  qttools,
   readline,
-  qtwebsockets,
-  qtwayland,
   useSCEL ? false,
   emacs,
   gitUpdater,
@@ -30,16 +26,16 @@
 
 stdenv.mkDerivation rec {
   pname = "supercollider";
-  version = "3.13.1";
+  version = "3.14.1";
 
   src = fetchurl {
     url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+    sha256 = "sha256:ee640c68777ae697682066ce5c4a8b7e56c5b223e76c79c13b5be5387ee55bb2";
   };
 
   patches = [
     # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
-    ./supercollider-3.12.0-env-dirs.patch
+    # ./supercollider-3.12.0-env-dirs.patch
 
     # Fixes the build with CMake 4
     (fetchpatch {
@@ -54,17 +50,17 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
-  '';
+  # postPatch = ''
+  #   substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
+  # '';
 
   strictDeps = true;
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    qttools
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals useSCEL [ emacs ];
 
@@ -75,9 +71,9 @@ stdenv.mkDerivation rec {
     fftw
     curl
     libxt
-    qtbase
-    qtwebsockets
-    qtwayland
+    qt6.qtbase
+    qt6.qtwebsockets
+    qt6.qtwayland
     readline
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
