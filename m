From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: add `cuda-bindings` to `dependencies`
Date: Sun, 09 Aug 2026 06:12:14 +0000
Message-ID: <550703.patch.b9fcc23f55bd@nixpkgs.nixlore.dev>
In-Reply-To: <550703@nixpkgs.nixlore.dev>
References: <550703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550703/commits/b9fcc23f55bd68079913ea9a52d745070a1e0ac6
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added a `passthru.tests` for a real import test, which fails
without adding `cuda-bindings` to the `dependencies`.
---
 .../python-modules/cuda-core/default.nix      | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index b04569e1271f..6eb6f075e1fa 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -24,6 +24,8 @@
 
   # passthru
   cuda-core,
+  python,
+  runCommand,
 
   cudaSupport ? config.cudaSupport,
 }:
@@ -80,6 +82,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   '';
 
   dependencies = [
+    cuda-bindings
     cuda-pathfinder
     numpy
   ];
@@ -118,9 +121,22 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   # Tests require a GPU
   doCheck = false;
 
-  passthru.gpuCheck = cuda-core.overridePythonAttrs {
-    requiredSystemFeatures = [ "cuda" ];
-    doCheck = true;
+  passthru = {
+    tests = {
+      import-clean-env =
+        runCommand "import-clean-env-cuda-core"
+          {
+            nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+          }
+          ''
+            python -c 'import cuda.core'
+            touch $out
+          '';
+    };
+    gpuCheck = cuda-core.overridePythonAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+      doCheck = true;
+    };
   };
 
   meta = {
