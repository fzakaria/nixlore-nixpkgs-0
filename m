From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4
Date: Tue, 30 Sep 2025 03:55:01 +0000
Message-ID: <447375.patch.6d713db4ef9c@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375/commits/6d713db4ef9c7c7cf9a4129d8ffb18d969a8ef15
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/soqt/default.nix | 45 ++++++++++++---------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/soqt/default.nix b/pkgs/development/libraries/soqt/default.nix
index a02f91e527eb..fd77508db80b 100644
--- a/pkgs/development/libraries/soqt/default.nix
+++ b/pkgs/development/libraries/soqt/default.nix
@@ -1,43 +1,50 @@
 {
-  fetchFromGitHub,
   lib,
   stdenv,
+  fetchFromGitHub,
+  cmake,
   coin3d,
   qtbase,
-  cmake,
-  pkg-config,
+  testers,
+  wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soqt";
-  version = "2020-12-05-unstable";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "coin3d";
     repo = "soqt";
-    # rev = "SoQt-${version}";
-    rev = "fb8f655632bb9c9c60e0ff9fa69a5ba22d3ff99d";
-    hash = "sha256-YoBq8P3Tag2Sepqxf/qIcJDBhH/gladBmDUj78aacZs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H904mFfrELjB6ZVhypaKJd+pu5y+aVV4foryrsN7IqE=";
     fetchSubmodules = true;
   };
 
-  buildInputs = [
-    coin3d
-    qtbase
-  ];
-
   nativeBuildInputs = [
     cmake
-    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    coin3d
+    qtbase
   ];
 
   dontWrapQtApps = true;
 
-  meta = with lib; {
+  passthru.tests = {
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "soqt" ];
+      package = finalAttrs.finalPackage;
+      nativeBuildInputs = [ wrapQtAppsHook ];
+    };
+  };
+
+  meta = {
     homepage = "https://github.com/coin3d/soqt";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     description = "Glue between Coin high-level 3D visualization library and Qt";
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.unix;
   };
-}
+})
