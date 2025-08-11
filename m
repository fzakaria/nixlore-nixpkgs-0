From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numpy: fix cross compilation
Date: Mon, 11 Aug 2025 13:43:44 +0000
Message-ID: <432809.patch.9fb307decad1@nixpkgs.nixlore.dev>
In-Reply-To: <432809@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809/commits/9fb307decad123d1682a4db986c91e5e2813baed
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #367574
---
 pkgs/development/python-modules/numpy/2.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index d4ea336d499a..343e75aaad60 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -35,9 +35,17 @@
 assert (!blas.isILP64) && (!lapack.isILP64);
 
 let
+  longDoubleName =
+    {
+      "binary64" = "DOUBLE";
+      "binary128" = "QUAD";
+      "x87_extended" = "EXTENDED";
+    }
+    .${stdenv.hostPlatform.IEEE_format};
+  endianness = if stdenv.hostPlatform.isLittleEndian then "LE" else "BE";
   cfg = writeTextFile {
     name = "site.cfg";
-    text = lib.generators.toINI { } {
+    text = lib.generators.toINI { } ({
       ${blas.implementation} = {
         include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
         library_dirs = "${blas}/lib:${lapack}/lib";
@@ -54,7 +62,11 @@ let
         library_dirs = "${blas}/lib";
         runtime_library_dirs = "${blas}/lib";
       };
-    };
+    } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+      properties = {
+        longdouble_format = "IEEE_${longDoubleName}_${endianness}";
+      };
+    });
   };
 in
 buildPythonPackage rec {
