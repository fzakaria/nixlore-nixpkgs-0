From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwuzla: 0.9.1 -> 0.10.0
Date: Sat, 14 Nov 2026 12:03:16 +0000
Message-ID: <588102.patch.a3492d550b31@nixpkgs.nixlore.dev>
In-Reply-To: <588102@nixpkgs.nixlore.dev>
References: <588102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588102/commits/a3492d550b31a5bb731c2bc446614389494b6e5b
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/bitwuzla/bitwuzla/blob/0.10.0/NEWS.md
---
 pkgs/by-name/bi/bitwuzla/package.nix | 45 +++++++++++++++++++---------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 0f4cdddd4fe9..6933aaabf478 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -11,7 +11,6 @@
   gtest,
   gmp,
   cadical,
-  cadical' ? cadical.override { version = "2.1.3"; },
   cryptominisat,
   kissat,
   zlib,
@@ -23,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwuzla";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "bitwuzla";
     repo = "bitwuzla";
     tag = finalAttrs.version;
-    hash = "sha256-3uStLdDFhXVgqzremUPRbxPUcl0IqVg5MRLltgm8rCA=";
+    hash = "sha256-eRIvcRHNH88uopWRkgQS2hOYaCKWv1JbqCDMrbp8fOw=";
   };
 
   strictDeps = true;
@@ -43,17 +42,32 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  buildInputs = [
-    cadical'
-    cryptominisat
-    btor2tools
-    symfpu
-    gmp
-    zlib
-    kissat
-    aiger
-    mpfr
-  ];
+  buildInputs =
+    let
+      # these patches are required to fix a linking error where kissat and cadical conflict on some kitten symbols
+      cadical' = cadical.overrideAttrs (old: {
+        postPatch =
+          (old.postPatch or "")
+          # sh
+          + ''
+            cp ${finalAttrs.src}/subprojects/packagefiles/cadical/src/kitten_prefix.h src
+            for i in ${finalAttrs.src}/subprojects/packagefiles/cadical/*.patch; do
+              patch -p1 < "$i"
+            done
+          '';
+      });
+    in
+    [
+      cadical'
+      cryptominisat
+      btor2tools
+      symfpu
+      gmp
+      zlib
+      kissat
+      aiger
+      mpfr
+    ];
 
   mesonFlags = [
     # note: the default value for default_library fails to link dynamic dependencies
@@ -64,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Daiger=true"
 
     (lib.strings.mesonEnable "testing" finalAttrs.finalPackage.doCheck)
+
+    "-Dmimalloc=disabled"
   ];
 
   nativeCheckInputs = [ python3 ];
@@ -98,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SMT solver for fixed-size bit-vectors, floating-point arithmetic, arrays, and uninterpreted functions";
     mainProgram = "bitwuzla";
     homepage = "https://bitwuzla.github.io";
+    changelog = "https://github.com/bitwuzla/bitwuzla/blob/${finalAttrs.version}/NEWS.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ symphorien ];
