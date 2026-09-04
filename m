From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: 0.17.0 -> 0.18.0
Date: Fri, 04 Sep 2026 08:53:21 +0000
Message-ID: <559806.patch.0b9dbfd5fd88@nixpkgs.nixlore.dev>
In-Reply-To: <559806@nixpkgs.nixlore.dev>
References: <559806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559806/commits/0b9dbfd5fd88009d9501bb55584a95df3f80266c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/ao/compare/v0.17.0...v0.18.0

Changelog: https://github.com/pytorch/ao/releases/tag/v0.18.0
---
 .../python-modules/torchao/default.nix            | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 984b3fadbee6..1a072ccffc67 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   replaceVars,
 
   # build-system
@@ -21,6 +20,7 @@
 
   # tests
   bitsandbytes,
+  datasets,
   expecttest,
   fire,
   pytest-xdist,
@@ -43,20 +43,16 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "torchao";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "ao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mry6jsZKkoC8dq3fYNsRyGbL4+S8ZYuHpkETNDy5qsg=";
+    hash = "sha256-szPyGqvvXSboDRcsLKAkXSBI+Kgx4Fganw/SlONimcY=";
   };
 
-  # AttributeError: 'typing.Union' object has no attribute '__module__' and no __dict__ for setting
-  # new attributes. Did you mean: '__reduce__'?
-  disabled = pythonAtLeast "3.14";
-
   patches = lib.optionals isAarch64Darwin [
     ./use-system-cpuinfo.patch
     (replaceVars ./use-llvm-openmp.patch {
@@ -96,6 +92,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bitsandbytes
+    datasets
     expecttest
     fire
     parameterized
@@ -302,10 +299,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = [
-    # ImportError: cannot import name 'ToyLinearModel' from 'torchao.testing.model_architectures'
-    "benchmarks/microbenchmarks/test/test_benchmark_profiler.py"
-    "benchmarks/microbenchmarks/test/test_utils.py"
-
     # ImportError: cannot import name 'fp8_blockwise_weight_dequant' from 'torchao.kernel.blockwise_quantization'
     "test/kernel/test_blockwise_triton.py"
   ]
