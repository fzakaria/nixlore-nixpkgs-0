From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blender: formatting
Date: Thu, 15 Oct 2026 13:22:09 +0000
Message-ID: <574457.patch.0bd39d2e759b@nixpkgs.nixlore.dev>
In-Reply-To: <574457@nixpkgs.nixlore.dev>
References: <574457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574457/commits/0bd39d2e759b48dbfc49a07797085c01ed12d03b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alphabetize.
---
 pkgs/by-name/bl/blender/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 8066aba004cc..5e277939f2d7 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -24,8 +24,12 @@
   gettext,
   glew,
   gmp,
+  intel-compute-runtime,
+  intel-graphics-compiler,
+  intel-llvm,
   jackaudioSupport ? false,
   jemalloc,
+  level-zero,
   lib,
   libdecor,
   libepoxy,
@@ -53,8 +57,10 @@
   mesa,
   meshoptimizer,
   nix-update-script,
+  oneapiSupport ? false,
   onetbb,
   openal,
+  opencl-headers,
   opencolorio,
   openexr,
   openimagedenoise,
@@ -86,12 +92,6 @@
   waylandSupport ? stdenv.hostPlatform.isLinux,
   zlib,
   zstd,
-  level-zero,
-  intel-compute-runtime,
-  intel-llvm,
-  intel-graphics-compiler,
-  oneapiSupport ? false,
-  opencl-headers,
 }:
 
 let
@@ -220,11 +220,11 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
   ]
   ++ lib.optionals oneapiSupport [
-    (lib.cmakeFeature "SYCL_ROOT_DIR" "${intel-llvm}")
+    (lib.cmakeFeature "IGC_INSTALL_DIR" "${intel-graphics-compiler}")
     (lib.cmakeFeature "LEVEL_ZERO_ROOT_DIR" "${level-zero}")
     (lib.cmakeFeature "OCLOC_INSTALL_DIR" "${intel-compute-runtime}")
-    (lib.cmakeFeature "IGC_INSTALL_DIR" "${intel-graphics-compiler}")
     (lib.cmakeFeature "SYCL_CPP_FLAGS" "--verbose")
+    (lib.cmakeFeature "SYCL_ROOT_DIR" "${intel-llvm}")
   ]
   ++ lib.optionals rocmSupport [
     (lib.cmakeBool "WITH_CYCLES_DEVICE_HIPRT" false)
