From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simgear: darwin support
Date: Thu, 09 Apr 2026 09:45:33 +0000
Message-ID: <508268.patch.51261e3310e5@nixpkgs.nixlore.dev>
In-Reply-To: <508268@nixpkgs.nixlore.dev>
References: <508268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508268/commits/51261e3310e51375970894e819f03034fc162af6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgear/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index e70558ddbea6..c7c0682e52fb 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -14,7 +14,7 @@
   libxmu,
   libGLU,
   libGL,
-  boost179,
+  boost,
   zlib,
   libjpeg,
   freealut,
@@ -44,6 +44,18 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     plib
+    boost
+    zlib
+    libjpeg
+    freealut
+    openscenegraph
+    openal
+    expat
+    apr
+    curl
+    xz
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libglut
     xorgproto
     libx11
@@ -55,16 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     libGLU
     libGL
-    boost179
-    zlib
-    libjpeg
-    freealut
-    openscenegraph
-    openal
-    expat
-    apr
-    curl
-    xz
   ];
 
   propagatedBuildInputs = [ c-ares ];
@@ -73,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simulation construction toolkit";
     homepage = "https://wiki.flightgear.org/SimGear";
     maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.lgpl2;
   };
 })
