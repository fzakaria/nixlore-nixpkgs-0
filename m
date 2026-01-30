From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] suitesparse: use BLAS and LAPACK archives on static platforms
Date: Fri, 30 Jan 2026 01:42:42 +0000
Message-ID: <485208.patch.3dee3955b94d@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208/commits/3dee3955b94dc9ec003d59d5fd7a080e071eab47
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suitesparse/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index d41c4cb1c63f..0e33e1bb6ffc 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -23,6 +23,8 @@
 let
   stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  inherit (effectiveStdenv) hostPlatform;
+  libraryExtension = hostPlatform.extensions.sharedLibrary or hostPlatform.extensions.staticLibrary;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
@@ -109,8 +111,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SUITESPARSE_USE_FORTRAN" effectiveStdenv.cc.isGNU)
   ]
   ++ lib.optionals (!enableAccelerate) [
-    (lib.cmakeFeature "BLAS_LIBRARIES" "${lib.getLib blas}/lib/libblas${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
-    (lib.cmakeFeature "LAPACK_LIBRARIES" "${lib.getLib lapack}/lib/liblapack${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
+    (lib.cmakeFeature "BLAS_LIBRARIES" "${lib.getLib blas}/lib/libblas${libraryExtension}")
+    (lib.cmakeFeature "LAPACK_LIBRARIES" "${lib.getLib lapack}/lib/liblapack${libraryExtension}")
   ]
   ++ lib.optionals (effectiveStdenv.hostPlatform != effectiveStdenv.buildPlatform) [
     # GraphBLAS JIT builds a native helper binary (grb_jitpackage) but uses
