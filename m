From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] kissfft: 131.1.0 -> 131.2.0
Date: Thu, 10 Dec 2026 17:36:17 +0000
Message-ID: <600436.patch.dcef34f0f34a@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/dcef34f0f34a0a74e665c16456bd892c56edd21e
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with latest cmake. Also remove prehistoric hack.
---
 pkgs/by-name/ki/kissfft/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kissfft/package.nix b/pkgs/by-name/ki/kissfft/package.nix
index 985ecb761996..211c61e0ff33 100644
--- a/pkgs/by-name/ki/kissfft/package.nix
+++ b/pkgs/by-name/ki/kissfft/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -17,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kissfft-${datatype}${lib.optionalString enableOpenmp "-openmp"}";
-  version = "131.1.0";
+  version = "131.2.0";
 
   outputs = [
     "bin"
@@ -29,13 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "mborgerding";
     repo = "kissfft";
     rev = finalAttrs.version;
-    hash = "sha256-ukikTVnmKomKXTo6zc+PhpZzEkzXN2imFwZOYlfR3Pk=";
+    hash = "sha256-fGOwH9CjXPxlxIny3L6z2MqeoRScjkjhFjqBTuQvjVU=";
   };
 
   patches = [
     # Fix FFTW dependency check
     # https://github.com/mborgerding/kissfft/pull/95
     ./fix-fftw-dependency-check.patch
+
+    # backport fix for Python tests
+    (fetchpatch {
+      url = "https://github.com/mborgerding/kissfft/commit/797c8ca9ebb6a61446f907cb24611f3a6a4302bf.diff";
+      hash = "sha256-lghgz8+yMEsTqhBNZgUeXMPiAT/ijAnHzJq9dbKDpIw=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -67,15 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # https://bugs.llvm.org/show_bug.cgi?id=45034
-  postPatch =
-    lib.optionalString
-      (stdenv.hostPlatform.isLinux && stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "10")
-      ''
-        substituteInPlace CMakeLists.txt \
-          --replace "-ffast-math" ""
-      '';
-
   meta = {
     description = "Mixed-radix Fast Fourier Transform based up on the KISS principle";
     homepage = "https://github.com/mborgerding/kissfft";
