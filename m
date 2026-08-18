From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gfan: modernize
Date: Tue, 18 Aug 2026 23:19:24 +0000
Message-ID: <554108.patch.ed334515dd5b@nixpkgs.nixlore.dev>
In-Reply-To: <554108@nixpkgs.nixlore.dev>
References: <554108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554108/commits/ed334515dd5b78f17cd4a02b418a78eb2e77add6
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfan/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index e01e3d8d5b7c..4e9cbda1c691 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -11,9 +11,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gfan";
   version = "0.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://home.math.au.dk/jensen/software/gfan/gfan${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-q4M3V+Hk1KmGYvSqaROUAT6poib2QWuPhWU1bW/MmJ4=";
+    hash = "sha256-q4M3V+Hk1KmGYvSqaROUAT6poib2QWuPhWU1bW/MmJ4=";
   };
 
   patches = [
@@ -28,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "clang-fix-miscompilation.patch";
       url = "https://raw.githubusercontent.com/sagemath/sage/eea1f59394a5066e9acd8ae39a90302820914ee3/build/pkgs/gfan/patches/nodel.patch";
-      sha256 = "sha256-RrncSgFyrBIk/Bwe3accxiJ2rpOSJKQ84cV/uBvQsDc=";
+      hash = "sha256-RrncSgFyrBIk/Bwe3accxiJ2rpOSJKQ84cV/uBvQsDc=";
     })
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
@@ -64,8 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
   # The test runner still exits successfully when there are failed tests, so check
   # stdout to see if anything failed.
   checkPhase = ''
+    runHook preCheck
     make check | tee "$TMPDIR/test.log"
     ! grep -q "Failed tests:" "$TMPDIR/test.log"
+    runHook postCheck
   '';
 
   meta = {
@@ -73,8 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     license =
       with lib.licenses;
       OR [
-        gpl2
-        gpl3
+        gpl2Only
+        gpl3Only
       ];
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
