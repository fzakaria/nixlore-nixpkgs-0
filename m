From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beebeep: refactor package definitions.
Date: Sun, 20 Jul 2025 15:32:14 +0000
Message-ID: <426963.patch.3fa514ea7002@nixpkgs.nixlore.dev>
In-Reply-To: <426963@nixpkgs.nixlore.dev>
References: <426963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426963/commits/3fa514ea70023901282551db1d18c9c53916388b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beebeep/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/be/beebeep/package.nix b/pkgs/by-name/be/beebeep/package.nix
index 970680b8251a..929fc7dc1277 100644
--- a/pkgs/by-name/be/beebeep/package.nix
+++ b/pkgs/by-name/be/beebeep/package.nix
@@ -1,29 +1,25 @@
 {
   lib,
-  mkDerivation,
   fetchzip,
-  wrapQtAppsHook,
   autoPatchelfHook,
-  qtbase,
-  qtmultimedia,
-  qtx11extras,
+  libsForQt5,
 }:
 
-mkDerivation rec {
+libsForQt5.mkDerivation rec {
   pname = "beebeep";
   version = "5.8.6";
 
   src = fetchzip {
     url = "https://netix.dl.sourceforge.net/project/beebeep/Linux/beebeep-${version}-qt5-amd64.tar.gz";
-    sha256 = "sha256-YDgFRXFBM1tjLP99mHYJadgccHJYYPAZ1kqR+FngLKU=";
+    hash = "sha256-YDgFRXFBM1tjLP99mHYJadgccHJYYPAZ1kqR+FngLKU=";
   };
 
   nativeBuildInputs = [
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
     autoPatchelfHook
   ];
 
-  buildInputs = [
+  buildInputs = with libsForQt5; [
     qtbase
     qtmultimedia
     qtx11extras
@@ -34,12 +30,12 @@ mkDerivation rec {
     cp * $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.beebeep.net/";
     description = "BeeBEEP is the free office messenger that is indispensable in all those places where privacy and security are an essential requirement";
     mainProgram = "beebeep";
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mglolenstine ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mglolenstine ];
   };
 }
