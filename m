From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] ocs-url: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:49 +0000
Message-ID: <528188.patch.f32eca55c7fe@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/f32eca55c7fe4c1ad91ad2990ecb2340d80d9df4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocs-url/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/ocs-url/package.nix b/pkgs/by-name/oc/ocs-url/package.nix
index b24171bd1c81..5950926fc4c3 100644
--- a/pkgs/by-name/oc/ocs-url/package.nix
+++ b/pkgs/by-name/oc/ocs-url/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchgit,
-  libsForQt5,
+  qt5,
 }:
 
 let
@@ -37,12 +37,12 @@ stdenv.mkDerivation {
     cp -r ${qtil_src.name}/* $sourceRoot/lib/qtil/
   '';
 
-  buildInputs = with libsForQt5.qt5; [
-    qtbase
-    qtsvg
-    qtquickcontrols
-    qmake
-    wrapQtAppsHook
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtquickcontrols
+    qt5.qmake
+    qt5.wrapQtAppsHook
   ];
 
   meta = {
