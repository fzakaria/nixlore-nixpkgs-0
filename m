From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] multicharge: allow ILP64 math
Date: Wed, 07 Oct 2026 14:41:29 +0000
Message-ID: <571347.patch.654c0f7d6de6@nixpkgs.nixlore.dev>
In-Reply-To: <571347@nixpkgs.nixlore.dev>
References: <571347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571347/commits/654c0f7d6de6a852789eb44e6d4246e328d56c19
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multicharge/package.nix | 27 ++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multicharge/package.nix b/pkgs/by-name/mu/multicharge/package.nix
index 625263e9d163..8005d47dd9ea 100644
--- a/pkgs/by-name/mu/multicharge/package.nix
+++ b/pkgs/by-name/mu/multicharge/package.nix
@@ -15,7 +15,7 @@
   mstore,
 }:
 
-assert !blas.isILP64 && !lapack.isILP64;
+assert blas.isILP64 == lapack.isILP64;
 assert (
   builtins.elem buildType [
     "meson"
@@ -64,6 +64,31 @@ stdenv.mkDerivation (finalAttrs: {
     mstore
   ];
 
+  # For the Meson build, the `ilp64` option sets the -DIK=i8 preprocessor flag
+  # for 64-bit integer BLAS/LAPACK calls.  Because nixpkgs always provides the
+  # BLAS library as `libblas` (regardless of the integer size), the `custom`
+  # LAPACK vendor is used with explicit library names when ILP64 is enabled,
+  # instead of the upstream default which would look for `libblas64`.
+  mesonFlags = [
+    "-Dilp64=${if blas.isILP64 then "true" else "false"}"
+  ]
+  ++ lib.optionals blas.isILP64 [
+    "-Dlapack=custom"
+    "-Dcustom_libraries=blas,lapack"
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_ILP64" blas.isILP64)
+  ]
+  ++ lib.optionals blas.isILP64 [
+    "-DBLAS_LIBRARIES=${lib.getLib blas}/lib/libblas${
+      if stdenv.hostPlatform.isStatic then ".a" else stdenv.hostPlatform.extensions.sharedLibrary
+    }"
+    "-DLAPACK_LIBRARIES=${lib.getLib lapack}/lib/liblapack${
+      if stdenv.hostPlatform.isStatic then ".a" else stdenv.hostPlatform.extensions.sharedLibrary
+    }"
+  ];
+
   outputs = [
     "out"
     "dev"
