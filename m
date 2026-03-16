From: "Markus Theil" <markus.theil@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] botan3: 3.10.0 -> 3.11.0
Date: Mon, 16 Mar 2026 12:31:18 +0000
Message-ID: <500384.patch.2d36b99d5fcb@nixpkgs.nixlore.dev>
In-Reply-To: <500384@nixpkgs.nixlore.dev>
References: <500384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500384/commits/2d36b99d5fcb988c9c6816f6fc49a3402502d8f9
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://botan.randombit.net/news.html#version-3-11-0-2026-03-15

Notable security fixes:
- Fix OCSP verification
- Fix concurrent access to (stateful) signature/KEM schemes like ML-KEM

Signed-off-by: Markus Theil <markus.theil@secunet.com>
---
 pkgs/by-name/bo/botan3/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index c44b6e9eb5db..9c438d69082d 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -18,6 +18,11 @@
 
   # build ESDM RNG plugin
   withEsdm ? false,
+  # build with jitterentropy RNG plugin,
+  # default disabled, health tests may fail without
+  # configuration of OSR and related parameters
+  # in jitterentropy
+  withJitterentropy ? false,
   # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
   withTpm2 ? false,
   policy ? null,
@@ -55,7 +60,7 @@ let
       '';
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.10.0";
+  version = "3.11.0";
   pname = "botan";
 
   __structuredAttrs = true;
@@ -77,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "randombit";
     repo = "botan";
     tag = finalAttrs.version;
-    hash = "sha256-E4kKk4ry3SMn2DbnUTVx22lcAWDxxbo8DLyixjr/S6A=";
+    hash = "sha256-jjrO43SItFi+6FrU9B45Y1GK+6V5ZIgaYaMHkgRh4IE=";
   };
 
   nativeBuildInputs = [
@@ -92,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
     tpm2-tss
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+  ++ lib.optionals (withJitterentropy && !stdenv.hostPlatform.isMinGW) [
     jitterentropy
   ]
   ++ lib.optionals (withEsdm && !stdenv.hostPlatform.isMinGW) [
@@ -129,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
     "--with-tpm2"
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+  ++ lib.optionals (withJitterentropy && !stdenv.hostPlatform.isMinGW) [
     "--enable-modules=jitter_rng"
   ]
   ++ lib.optionals (withEsdm && !stdenv.hostPlatform.isMinGW) [
