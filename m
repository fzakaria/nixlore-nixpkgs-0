From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.numba: tbb support
Date: Sun, 22 Mar 2026 18:29:45 +0000
Message-ID: <502269.patch.0c7448c0e7d5@nixpkgs.nixlore.dev>
In-Reply-To: <502269@nixpkgs.nixlore.dev>
References: <502269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502269/commits/0c7448c0e7d56cbddb1a4b9255a79141e899ff56
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 506f0e10dfd6..52e468e6a852 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   replaceVars,
   fetchpatch,
+  symlinkJoin,
 
   # nativeBuildInputs
   setuptools,
@@ -12,6 +13,7 @@
   # dependencies
   llvmlite,
   numpy,
+  onetbb,
 
   # tests
   numba,
@@ -35,6 +37,16 @@
 
 let
   cudatoolkit = cudaPackages.cuda_nvcc;
+
+  # numba needs both `lib/` and `include/` in that path, so we make a `_joined` output for it.
+  onetbb_joined = symlinkJoin {
+    name = "onetbb_joined";
+    paths = [
+      onetbb.dev
+      onetbb.out
+    ];
+  };
+
 in
 buildPythonPackage (finalAttrs: {
   version = "0.63.1";
@@ -56,12 +68,28 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-M7Hdc1Qakclz7i/HujBUqVEWFsHj9ZGQDzb8Ze9AztA=";
   };
 
+  env.TBBROOT = "${onetbb_joined}";
+
   postPatch = ''
     substituteInPlace numba/cuda/cudadrv/driver.py \
       --replace-fail \
         "dldir = [" \
         "dldir = [ '${addDriverRunpath.driverLink}/lib', "
-  '';
+  ''
+  +
+    # At runtime, `numba` does `CDLL('libtbb.so.12')` in `_check_tbb_version_compatible()`
+    # to check the TBB version before loading the TBB threading layer.
+    # That bare `dlopen` does not find the library without `LD_LIBRARY_PATH`.
+    # We patch it to use the absolute path instead.
+    ''
+      substituteInPlace numba/np/ufunc/parallel.py \
+        --replace-fail \
+          "libtbb_name = 'libtbb.so.12'" \
+          "libtbb_name = '${onetbb_joined}/lib/libtbb.so.12'" \
+        --replace-fail \
+          "libtbb_name = 'libtbb.12.dylib'" \
+          "libtbb_name = '${onetbb_joined}/lib/libtbb.12.dylib'"
+    '';
 
   build-system = [
     setuptools
