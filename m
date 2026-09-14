From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] globalarrays: fix ILP64 handling and cleanup
Date: Mon, 14 Sep 2026 22:11:11 +0000
Message-ID: <563354.patch.c1c0ff3c1e9f@nixpkgs.nixlore.dev>
In-Reply-To: <563354@nixpkgs.nixlore.dev>
References: <563354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563354/commits/c1c0ff3c1e9fb59de1b48de3fa70c6bf2f183a9c
X-GitHub-Login: nivais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

globalarrays can now be built as LP64 and ILP64 variant.
This also adds globalarrays-ilp64 as seperate attribute set
and propagates the isILP64 as passthru attribute.
---
 pkgs/by-name/gl/globalarrays/package.nix | 31 +++++++++++++++---------
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gl/globalarrays/package.nix b/pkgs/by-name/gl/globalarrays/package.nix
index 8372e0459e61..83d27be9543a 100644
--- a/pkgs/by-name/gl/globalarrays/package.nix
+++ b/pkgs/by-name/gl/globalarrays/package.nix
@@ -16,30 +16,39 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "GlobalArrays";
     repo = "ga";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-leCvbWteOp7z7ORwtljA+KslHUptY2vdupZTmAjsArg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-leCvbWteOp7z7ORwtljA+KslHUptY2vdupZTmAjsArg=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     gfortran
+    mpi
+    openssh
   ];
+
   buildInputs = [
     mpi
     blas
-    openssh
   ];
 
+  passthru = { inherit (blas) isILP64; };
+
   env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
-  preConfigure = ''
-    configureFlagsArray+=( "--enable-i8" \
-                           "--with-mpi" \
-                           "--with-mpi3" \
-                           "--enable-eispack" \
-                           "--enable-underscoring" \
-                           "--with-blas8=${blas}/lib -lblas" )
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  configureFlags = [
+    "--with-mpi"
+    "--with-mpi3"
+    "--enable-eispack"
+    "--enable-underscoring"
+  ]
+  ++ lib.optionals blas.isILP64 [
+    "--enable-i8"
+    "--with-blas8=-lblas"
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2148a29c465c..f3cef5f6d2ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10027,6 +10027,8 @@ with pkgs;
 
   blas-ilp64 = blas.override { isILP64 = true; };
 
+  globalarrays-ilp64 = globalarrays.override { blas = blas-ilp64; };
+
   lapack-ilp64 = lapack.override { isILP64 = true; };
 
   liblapack = lapack-reference;
