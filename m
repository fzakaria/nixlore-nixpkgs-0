From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cuda-modules: expose stable Jetson capability API in _cuda.lib and _cuda.db
Date: Mon, 15 Jun 2026 19:38:47 +0000
Message-ID: <532065.patch.ff3645406b9b@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065/commits/ff3645406b9b66c6da6832a23edd50a116e4f350
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the previously added functions to be used in the public API of _cuda, so they can be safely called from lib or from any code that receives _cuda as an argument, without risking infinite recursion or relying on unstable, internal predicates.

Add stable, supported names for the two predicates consumers are most likely to need, plus the list primitive they are built on:

- cudaCapabilitiesJetsonSubset :: [CudaCapability] -> [CudaCapability]
- cudaCapabilitiesAreJetson    :: [CudaCapability] -> Bool
- cudaCapabilitiesAreJetsonArch :: String -> [CudaCapability] -> Bool

Also add db.jetsonArchNames :: [String] so callers can enumerate or validate arch names (e.g. "Ampere", "Blackwell") without hard-coding strings.
---
 .../cuda-modules/_cuda/db/default.nix         | 13 ++++
 .../cuda-modules/_cuda/lib/cuda.nix           | 78 +++++++++++++++++--
 .../cuda-modules/_cuda/lib/default.nix        |  3 +
 3 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index 7df06ff4ab6e..8b49072147ab 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -133,4 +133,17 @@ bootstrapData
   cudaArchNameToJetsonCapabilities = lib.groupBy (
     cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
   ) db.jetsonCudaCapabilities;
+
+  /**
+    The micro-architecture names that have at least one Jetson capability.
+
+    This is the set of valid `archName` values for `_cuda.lib.cudaCapabilitiesAreJetsonArch`.
+
+    # Type
+
+    ```
+    jetsonArchNames :: [String]
+    ```
+  */
+  jetsonArchNames = lib.attrNames db.cudaArchNameToJetsonCapabilities;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 83f39b0c45e3..fd4b03794617 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -1,4 +1,11 @@
 { _cuda, lib }:
+let
+  jetsonSubset =
+    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities;
+  jetsonArchSubset =
+    archName: cudaCapabilities:
+    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
+in
 {
   /**
     Returns whether a capability should be built by default for a particular CUDA version.
@@ -167,8 +174,7 @@
 
     : The list of CUDA capabilities to check
   */
-  _cudaCapabilitiesAreJetson =
-    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities != [ ];
+  _cudaCapabilitiesAreJetson = cudaCapabilities: jetsonSubset cudaCapabilities != [ ];
 
   /**
     Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
@@ -196,9 +202,71 @@
     : The list of CUDA capabilities to check
   */
   _cudaCapabilitiesAreJetsonArch =
-    archName: cudaCapabilities:
-    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities
-    != [ ];
+    archName: cudaCapabilities: jetsonArchSubset archName cudaCapabilities != [ ];
+
+  /**
+    Returns the Jetson capabilities within a list of CUDA capabilities.
+
+    # Type
+
+    ```
+    cudaCapabilitiesJetsonSubset :: (cudaCapabilities :: [CudaCapability]) -> [CudaCapability]
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to filter
+  */
+  cudaCapabilitiesJetsonSubset = jetsonSubset;
+
+  /**
+    Returns whether a list of CUDA capabilities includes any Jetson capability.
+
+    This is the stable public API for `_cudaCapabilitiesAreJetson`.
+
+    # Type
+
+    ```
+    cudaCapabilitiesAreJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to check
+  */
+  cudaCapabilitiesAreJetson = cudaCapabilities: jetsonSubset cudaCapabilities != [ ];
+
+  /**
+    Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
+    given micro-architecture.
+
+    This is the stable public API for `_cudaCapabilitiesAreJetsonArch`.
+
+    # Type
+
+    ```
+    cudaCapabilitiesAreJetsonArch
+      :: (archName :: String)
+      -> (cudaCapabilities :: [CudaCapability])
+      -> Bool
+    ```
+
+    # Inputs
+
+    `archName`
+
+    : The micro-architecture name (e.g. `"Ampere"`, `"Blackwell"`)
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to check
+  */
+  cudaCapabilitiesAreJetsonArch =
+    archName: cudaCapabilities: jetsonArchSubset archName cudaCapabilities != [ ];
 
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index f71435de74fc..cc20fcf10028 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -20,6 +20,9 @@
     _cudaCapabilityIsSupported
     _mkCudaVariants
     allowUnfreeCudaPredicate
+    cudaCapabilitiesAreJetson
+    cudaCapabilitiesAreJetsonArch
+    cudaCapabilitiesJetsonSubset
     ;
 
   # See ./meta.nix for documentation.
