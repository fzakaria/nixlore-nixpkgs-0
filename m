From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.pyamttings: fix cuda build
Date: Sat, 28 Feb 2026 10:30:40 +0000
Message-ID: <495151.patch.58aa5edb020e@nixpkgs.nixlore.dev>
In-Reply-To: <495151@nixpkgs.nixlore.dev>
References: <495151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495151/commits/58aa5edb020e344484d0845eff456ff734143cec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatting/default.nix          | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
index f53b44996d1e..e74dbd1eb9fd 100644
--- a/pkgs/development/python-modules/pymatting/default.nix
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -16,7 +16,9 @@
   pyopencl,
 
   # tests
+  pocl,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 
   config,
   cudaSupport ? config.cudaSupport,
@@ -49,7 +51,16 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pymatting" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.optionals cudaSupport [
+    # Provides a CPU-based OpenCL ICD so that pyopencl's module-level
+    # cl.create_some_context() succeeds without GPU hardware.
+    pocl
+    # pocl needs a writable $HOME for its kernel cache directory.
+    writableTmpDirAsHomeHook
+  ];
 
   disabledTests = [
     # no access to input data set
@@ -61,7 +72,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = lib.optionals cudaSupport [
-    # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
+    # Requires a CUDA driver for cupy GPU operations
     "tests/test_foreground.py"
   ];
 
