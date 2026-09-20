From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipmunk: 7.0.3 -> 7.0.3-unstable-2026-01-08
Date: Sun, 20 Sep 2026 23:21:56 +0000
Message-ID: <565373.patch.b35f275f1938@nixpkgs.nixlore.dev>
In-Reply-To: <565373@nixpkgs.nixlore.dev>
References: <565373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565373/commits/b35f275f193815628b8c0ee2f86552c5c558f687
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chipmunk/package.nix | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index 07b6c31b2040..829a246bb126 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromCodeberg,
   cmake,
   libglut,
   libGLU,
@@ -12,27 +12,20 @@
   xorgproto,
   libxi,
   libxmu,
-  fetchpatch,
   libxrandr,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chipmunk";
-  majorVersion = "7";
-  version = "${majorVersion}.0.3";
+  version = "7.0.3-unstable-2026-01-08";
 
-  src = fetchurl {
-    url = "https://chipmunk-physics.net/release/Chipmunk-${majorVersion}.x/Chipmunk-${version}.tgz";
-    sha256 = "06j9cfxsyrrnyvl7hsf55ac5mgff939mmijliampphlizyg0r2q4";
+  src = fetchFromCodeberg {
+    owner = "slembcke";
+    repo = "Chipmunk2D";
+    rev = "5b45034a8761518800e03dd79f33c3aad0bf7fee";
+    hash = "sha256-y8mTV2ZN1s3vLGwv0mlL3gsYRDHHw5DWQctlKg52WEk=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/slembcke/Chipmunk2D/commit/9a051e6fb970c7afe09ce2d564c163b81df050a8.patch";
-      sha256 = "0ps8bjba1k544vcdx5w0qk7gcjq94yfigxf67j50s63yf70k2n70";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libglut
@@ -55,8 +48,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Fast and lightweight 2D game physics library";
     mainProgram = "chipmunk_demos";
-    homepage = "http://chipmunk2d.net/";
+    homepage = "https://codeberg.org/slembcke/Chipmunk2D";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix; # supports Windows and MacOS as well, but those require more work
   };
-}
+})
