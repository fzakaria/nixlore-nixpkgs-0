From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.mlx{,-bin}: share example tests and test Metal runtime
Date: Tue, 26 May 2026 15:35:48 +0000
Message-ID: <524484.patch.88763a385ac7@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/88763a385ac7c4c4cd2889bc544c1f397e412f98
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix   | 21 +++++----
 .../python-modules/mlx/default.nix            | 26 ++---------
 pkgs/development/python-modules/mlx/tests.nix | 44 +++++++++++++++++++
 .../python-modules/mlx/wheel-sources.nix      |  2 +
 4 files changed, 62 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlx/tests.nix

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index edae305ea3ff..4b2408b4eb92 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -1,10 +1,11 @@
 {
   buildPythonPackage,
+  callPackage,
+  fetchFromGitHub,
   fetchPypi,
   lib,
   mlx-metal,
   python,
-  runCommand,
   stdenv,
 }:
 
@@ -61,14 +62,16 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mlx" ];
 
-  passthru.tests.linkedMetalRuntime =
-    runCommand "python${python.pythonVersion}-mlx-bin-linked-metal-runtime" { }
-      ''
-        test -L ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib
-        test -e ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib/libmlx.dylib
-        test -e ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib/mlx.metallib
-        touch $out
-      '';
+  passthru.tests = callPackage ./tests.nix {
+    mlx = finalAttrs.finalPackage;
+    metalSupport = true;
+    src = fetchFromGitHub {
+      owner = "ml-explore";
+      repo = "mlx";
+      tag = "v${finalAttrs.version}";
+      hash = wheelSources.testSourceHash;
+    };
+  };
 
   meta = {
     description = "Prebuilt MLX wheel for Apple silicon with Metal runtime";
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index d780dad3b28a..d43d963b347d 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -23,13 +23,10 @@
   openblas,
 
   # tests
+  callPackage,
   numpy,
   pytestCheckHook,
   python,
-  runCommand,
-
-  # passthru
-  mlx,
 }:
 
 let
@@ -151,24 +148,9 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     inherit gguf-tools;
 
-    tests = {
-      mlxTest =
-        runCommand "run-mlx-examples"
-          {
-            buildInputs = [ mlx ];
-            nativeBuildInputs = [ python ];
-          }
-          ''
-            cp ${finalAttrs.src}/examples/python/logistic_regression.py .
-            ${python.interpreter} logistic_regression.py
-            rm logistic_regression.py
-
-            cp ${finalAttrs.src}/examples/python/linear_regression.py .
-            ${python.interpreter} linear_regression.py
-            rm linear_regression.py
-
-            touch $out
-          '';
+    tests = callPackage ./tests.nix {
+      mlx = finalAttrs.finalPackage;
+      inherit (finalAttrs) src;
     };
 
     updateScript = lib.getExe (writeShellApplication {
diff --git a/pkgs/development/python-modules/mlx/tests.nix b/pkgs/development/python-modules/mlx/tests.nix
new file mode 100644
index 000000000000..9f1268d74069
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/tests.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mlx,
+  python,
+  runCommand,
+  src,
+  metalSupport ? false,
+}:
+
+{
+  mlxTest =
+    runCommand "run-mlx${lib.optionalString metalSupport "-bin"}-examples"
+      (
+        {
+          buildInputs = [ mlx ];
+          nativeBuildInputs = [ python ];
+        }
+        // lib.optionalAttrs metalSupport {
+          # Access to the Metal device requires running outside the sandbox.
+          __noChroot = true;
+        }
+      )
+      (
+        lib.optionalString metalSupport ''
+          ${python.interpreter} -c 'import mlx.core as mx; assert mx.metal.is_available(), "Metal is unavailable"'
+        ''
+        + ''
+          cp ${src}/examples/python/logistic_regression.py .
+          ${python.interpreter} logistic_regression.py
+          rm logistic_regression.py
+
+          cp ${src}/examples/python/linear_regression.py .
+          ${python.interpreter} linear_regression.py
+          rm linear_regression.py
+
+          cp ${src}/benchmarks/python/batch_matmul_bench.py .
+          cp ${src}/benchmarks/python/time_utils.py .
+          ${python.interpreter} batch_matmul_bench.py ${lib.optionalString metalSupport "--gpu"}
+          rm batch_matmul_bench.py time_utils.py
+
+          touch $out
+        ''
+      );
+}
diff --git a/pkgs/development/python-modules/mlx/wheel-sources.nix b/pkgs/development/python-modules/mlx/wheel-sources.nix
index 8babf817c2ef..c86f6024d2a3 100644
--- a/pkgs/development/python-modules/mlx/wheel-sources.nix
+++ b/pkgs/development/python-modules/mlx/wheel-sources.nix
@@ -1,5 +1,7 @@
 {
   version = "0.31.2";
+  # Hash of the upstream source used for examples and benchmarks matching the wheel version.
+  testSourceHash = "sha256-0Oxacz61WGWZrpWw+fMQjEQfwOx1l1L2d0kWl54/LrQ=";
 
   mlx = {
     "3.13-aarch64-darwin" = {
