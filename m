From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba: Add threading backend tests
Date: Sun, 22 Mar 2026 18:29:46 +0000
Message-ID: <502269.patch.bd416067d4f8@nixpkgs.nixlore.dev>
In-Reply-To: <502269@nixpkgs.nixlore.dev>
References: <502269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502269/commits/bd416067d4f82fd35443334def77a3351f9eaba2
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 52e468e6a852..7b5463cd7977 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -6,6 +6,7 @@
   replaceVars,
   fetchpatch,
   symlinkJoin,
+  runCommand,
 
   # nativeBuildInputs
   setuptools,
@@ -194,6 +195,47 @@ buildPythonPackage (finalAttrs: {
     numpy_1 = numba.override {
       numpy = numpy_1;
     };
+    # Tests whether the various numba threading backends work.
+    threadingLayers =
+      let
+        numbaTestScript = writers.writePython3 "numba-test" { } ''
+          import numba
+          import numpy as np
+          from numba import njit
+
+
+          print("numba from:", numba.__file__)
+
+
+          @njit(parallel=True)
+          def test():
+              return np.sum(np.arange(100))
+
+
+          print("Result:", test())
+          print("Threading layer:", numba.threading_layer())
+          print("Success")
+        '';
+        makeThreadingLayerTest =
+          threadingLayerName:
+          runCommand "${finalAttrs.pname}-test-${threadingLayerName}"
+            {
+              nativeBuildInputs = [
+                (python.withPackages (ps: [
+                  finalAttrs.finalPackage
+                ]))
+              ];
+            }
+            ''
+              NUMBA_THREADING_LAYER=${threadingLayerName} python ${numbaTestScript} > $out
+            '';
+      in
+
+      {
+        workqueue = makeThreadingLayerTest "workqueue";
+        omp = makeThreadingLayerTest "omp";
+        tbb = makeThreadingLayerTest "tbb";
+      };
   };
 
   meta = {
