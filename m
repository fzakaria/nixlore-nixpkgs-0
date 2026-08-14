From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: finalAttrs.doCheck -> finalAttrs.finalPackage.doCheck
Date: Fri, 14 Aug 2026 07:02:54 +0000
Message-ID: <552561.patch.43fd8af87547@nixpkgs.nixlore.dev>
In-Reply-To: <552561@nixpkgs.nixlore.dev>
References: <552561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552561/commits/43fd8af87547b0fa6ee4c2f8bc4ce060cbae0383
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ca/cadabra2/package.nix                        | 2 +-
 pkgs/by-name/co/collada-dom/package.nix                     | 2 +-
 pkgs/by-name/in/intel-llvm/unified-runtime.nix              | 6 +++---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix                | 2 +-
 pkgs/by-name/pi/picolibc/package.nix                        | 2 +-
 pkgs/by-name/qx/qxmpp/package.nix                           | 2 +-
 pkgs/by-name/un/unified-memory-framework/package.nix        | 4 ++--
 pkgs/development/python-modules/chromadb/default.nix        | 2 +-
 pkgs/development/python-modules/prefect/default.nix         | 2 +-
 .../snakemake-storage-plugin-xrootd/default.nix             | 4 +++-
 10 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
index 8f2db33d4b22..d083edc8de9d 100644
--- a/pkgs/by-name/ca/cadabra2/package.nix
+++ b/pkgs/by-name/ca/cadabra2/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeBool "PACKAGING_MODE" true)
 
-    (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index b4e8ac23cdab..a2f97441cb32 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "OPT_COMPILE_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "OPT_COMPILE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
index 41bdfd477ce0..8ae7309bd566 100644
--- a/pkgs/by-name/in/intel-llvm/unified-runtime.nix
+++ b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     filecheck
   ];
 
-  postPatch = lib.optionalString finalAttrs.doCheck ''
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
     # These tests don't run without setting UR_DPCXX,
     # however they aren't properly excluded, causing lit to fail.
     rm test/adapters/hip/lit.cfg.py
@@ -139,9 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "UR_ENABLE_LATENCY_HISTOGRAM" true)
 
-    (lib.cmakeBool "UR_BUILD_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "UR_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     # The test hello_world.test depends on the hello_world example, so build examples when testing
-    (lib.cmakeBool "UR_BUILD_EXAMPLES" finalAttrs.doCheck)
+    (lib.cmakeBool "UR_BUILD_EXAMPLES" finalAttrs.finalPackage.doCheck)
 
     (lib.cmakeBool "UR_BUILD_ADAPTER_L0" levelZeroSupport)
     (lib.cmakeBool "UR_BUILD_ADAPTER_L0_V2" levelZeroSupport)
diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 01440ba49408..4c4c8969b506 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "JRL_CMAKEMODULES_GENERATE_API_DOC" true)
-    (lib.cmakeBool "JRL_CMAKEMODULES_BUILD_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "JRL_CMAKEMODULES_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index edaa901b7786..0bffb8ddd2e9 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -78,7 +78,7 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     # rejects -ftls-model; fall back to non-thread-local errno.
     (lib.mesonBool "thread-local-storage" false)
   ]
-  ++ lib.optionals finalAttrs.doCheck [
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [
     (lib.mesonBool "tests" true)
     (lib.mesonBool "native-tests" canExecute)
     (lib.mesonBool "native-math-tests" canExecute)
diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index afc6aba94b68..dd04353ae4b0 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_DOCUMENTATION" false)
     (lib.cmakeBool "BUILD_EXAMPLES" false)
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_OMEMO" withOmemo)
     (lib.cmakeBool "WITH_ENCRYPTION" withEncryption)
     (lib.cmakeBool "WITH_GSTREAMER" withGstreamer)
diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index 62a66ff99354..b1ac7501e56c 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
   ]
-  ++ lib.optionals finalAttrs.doCheck [
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [
     numactl
     gtest
     gbenchmark
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "UMF_BUILD_LIBUMF_POOL_JEMALLOC" useJemalloc)
 
-    (lib.cmakeBool "UMF_BUILD_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "UMF_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     # We won't be able to run these inside the sandbox, so no use in building them
     (lib.cmakeBool "UMF_BUILD_GPU_TESTS" false)
     (lib.cmakeBool "UMF_BUILD_BENCHMARKS" false)
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 1c68f44e324d..1939b406b46c 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -188,7 +188,7 @@ buildPythonPackage (finalAttrs: {
 
   # Disable on aarch64-linux due to broken onnxruntime
   # https://github.com/microsoft/onnxruntime/issues/10038
-  pythonImportsCheck = lib.optionals finalAttrs.doCheck [ "chromadb" ];
+  pythonImportsCheck = lib.optionals finalAttrs.finalPackage.doCheck [ "chromadb" ];
 
   # Test collection breaks on aarch64-linux
   doCheck = with stdenv.buildPlatform; !(isAarch && isLinux);
diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 900f3de319e8..4bcc471e36f8 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -108,7 +108,7 @@ buildPythonPackage (finalAttrs: {
         'default-version = "3.6.24+nogit"' \
         'default-version = "${finalAttrs.version}"'
   ''
-  + lib.optionalString finalAttrs.doCheck ''
+  + lib.optionalString finalAttrs.finalPackage.doCheck ''
     substituteInPlace src/prefect/__init__.py \
       --replace-fail \
         '__development_base_path__: pathlib.Path = __module_path__.parents[1]' \
diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
index 802082fd6bfa..75e11a4fdc05 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
@@ -54,7 +54,9 @@ buildPythonPackage (finalAttrs: {
 
   # When doCheck is disabled, nnativeCheckInputs are not available and the package fails to import:
   #   ModuleNotFoundError: No module named 'snakemake'
-  pythonImportsCheck = lib.optionals finalAttrs.doCheck [ "snakemake_storage_plugin_xrootd" ];
+  pythonImportsCheck = lib.optionals finalAttrs.finalPackage.doCheck [
+    "snakemake_storage_plugin_xrootd"
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
