From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openboard: switch to qt6 and remove obsolete importer
Date: Fri, 29 Aug 2025 08:25:00 +0000
Message-ID: <438168.patch.5218f86dbca9@nixpkgs.nixlore.dev>
In-Reply-To: <438168@nixpkgs.nixlore.dev>
References: <438168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438168/commits/5218f86dbca9373a79785415745b5fd64f2cdd94
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openboard/package.nix | 47 +++++++++------------------
 1 file changed, 16 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index bce3f0317938..0fc368b5539a 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  libsForQt5,
+  qt6Packages,
   libGL,
   fontconfig,
   openssl,
@@ -27,28 +27,15 @@
 }:
 
 let
-  importer = stdenv.mkDerivation {
-    pname = "openboard-importer";
-    version = "0-unstable-2016-10-08";
-
-    src = fetchFromGitHub {
-      owner = "OpenBoard-org";
-      repo = "OpenBoard-Importer";
-      rev = "47927bda021b4f7f1540b794825fb0d601875e79";
-      sha256 = "19zhgsimy0f070caikc4vrrqyc8kv2h6rl37sy3iggks8z0g98gf";
-    };
-
-    nativeBuildInputs = [
-      libsForQt5.qmake
-      libsForQt5.wrapQtAppsHook
-    ];
-    buildInputs = [ libsForQt5.qtbase ];
-    dontWrapQtApps = true;
-
-    installPhase = ''
-      install -Dm755 OpenBoardImporter $out/bin/OpenBoardImporter
-    '';
-  };
+  inherit (qt6Packages)
+    qtbase
+    qttools
+    qtmultimedia
+    qtwebengine
+    qmake
+    wrapQtAppsHook
+    quazip
+    ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openboard";
@@ -76,14 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtxmlpatterns
-    libsForQt5.qttools
-    libsForQt5.qtwebengine
+    qtbase
+    qttools
+    qtwebengine
+    qtmultimedia
     libGL
     fontconfig
     openssl
@@ -101,13 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     lame
     fdk_aac
     libass
-    libsForQt5.quazip
+    quazip
     libXext
     libXfixes
   ];
 
-  propagatedBuildInputs = [ importer ];
-
   meta = with lib; {
     description = "Interactive whiteboard application";
     homepage = "https://openboard.ch/";
