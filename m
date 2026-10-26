From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.flash-linear-attention: run tests on passthru.gpuCheck
Date: Mon, 26 Oct 2026 20:41:09 +0000
Message-ID: <579386.patch.2b11343c29f1@nixpkgs.nixlore.dev>
In-Reply-To: <579386@nixpkgs.nixlore.dev>
References: <579386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579386/commits/2b11343c29f1a5688bc88044fd57b90733c0d97e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flash-linear-attention/default.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
index 31db5cfe724e..0e753a938a45 100644
--- a/pkgs/development/python-modules/flash-linear-attention/default.nix
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -15,6 +15,13 @@
   pandas,
   matplotlib,
   datasets,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+
+  # passthru
+  flash-linear-attention,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -52,8 +59,37 @@ buildPythonPackage (finalAttrs: {
     "fla.models"
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    # torch._inductor.exc.InductorError: PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+    writableTmpDirAsHomeHook
+  ];
+
+  # Run the tests from the repo root against the installed package
+  preCheck = ''
+    cd "$NIX_BUILD_TOP/$sourceRoot"
+    rm -rf fla split
+  '';
+
+  # The full test suite takes hours: only run a few representative tests.
+  enabledTestPaths = [
+    "tests/layers/test_gated_deltanet.py"
+    "tests/models/test_cache.py::test_crop"
+    "tests/models/test_cache.py::test_pickle"
+    "tests/models/test_cache.py::test_reset"
+    "tests/models/test_generation.py::test_generate"
+    "tests/models/test_modeling_gated_deltanet.py::test_generation"
+    "tests/models/test_modeling_gated_deltanet.py::test_modeling"
+    "tests/models/test_modeling_gla.py::test_generation"
+    "tests/modules/test_conv.py::test_conv"
+  ];
+
   # Tests require a GPU
   doCheck = false;
+  passthru.gpuCheck = flash-linear-attention.overridePythonAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+  };
 
   meta = {
     description = "Triton-based implementations of causal linear attention";
