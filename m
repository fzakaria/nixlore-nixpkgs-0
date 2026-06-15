From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cuda-modules: address review on capability-category helpers
Date: Mon, 15 Jun 2026 19:38:48 +0000
Message-ID: <532065.patch.1010748b7f10@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065/commits/1010748b7f106aa8b41d5c20354d8ad21520c33c
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply ConnorBaker's review feedback from PR #532065:

- Remove the private jetsonSubset/jetsonArchSubset let-bindings and indirect
  the Jetson predicates through _cuda.lib (getJetsonCudaCapabilities,
  getJetsonCudaCapabilitiesForArch) so overrides/extensions propagate through
  the fixpoint.
- Rename the join-predicates from ...Are... to ...Include... to reflect that
  they test whether *any* capability satisfies the category (join), not all
  (meet): _cudaCapabilitiesInclude{ArchitectureSpecific,FamilySpecific,Jetson,
  JetsonArch} and the public cudaCapabilitiesInclude{Jetson,JetsonArch}.
- Rename cudaCapabilitiesJetsonSubset to getJetsonCudaCapabilities and add
  getJetsonCudaCapabilitiesForArch.
---
 .../cuda-modules/_cuda/db/default.nix         |  2 +-
 .../cuda-modules/_cuda/lib/cuda.nix           | 75 ++++++++++++-------
 .../cuda-modules/_cuda/lib/default.nix        | 15 ++--
 3 files changed, 59 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index 8b49072147ab..478256920d2a 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -137,7 +137,7 @@ bootstrapData
   /**
     The micro-architecture names that have at least one Jetson capability.
 
-    This is the set of valid `archName` values for `_cuda.lib.cudaCapabilitiesAreJetsonArch`.
+    This is the set of valid `archName` values for `_cuda.lib.cudaCapabilitiesIncludeJetsonArch`.
 
     # Type
 
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index fd4b03794617..02fc8e8b1e05 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -1,11 +1,4 @@
 { _cuda, lib }:
-let
-  jetsonSubset =
-    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities;
-  jetsonArchSubset =
-    archName: cudaCapabilities:
-    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
-in
 {
   /**
     Returns whether a capability should be built by default for a particular CUDA version.
@@ -123,7 +116,7 @@ in
     # Type
 
     ```
-    _cudaCapabilitiesAreArchitectureSpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    _cudaCapabilitiesIncludeArchitectureSpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
     ```
 
     # Inputs
@@ -132,7 +125,7 @@ in
 
     : The list of CUDA capabilities to check
   */
-  _cudaCapabilitiesAreArchitectureSpecific =
+  _cudaCapabilitiesIncludeArchitectureSpecific =
     cudaCapabilities:
     lib.intersectLists _cuda.db.architectureSpecificCudaCapabilities cudaCapabilities != [ ];
 
@@ -144,7 +137,7 @@ in
     # Type
 
     ```
-    _cudaCapabilitiesAreFamilySpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    _cudaCapabilitiesIncludeFamilySpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
     ```
 
     # Inputs
@@ -153,7 +146,7 @@ in
 
     : The list of CUDA capabilities to check
   */
-  _cudaCapabilitiesAreFamilySpecific =
+  _cudaCapabilitiesIncludeFamilySpecific =
     cudaCapabilities:
     lib.intersectLists _cuda.db.familySpecificCudaCapabilities cudaCapabilities != [ ];
 
@@ -165,7 +158,7 @@ in
     # Type
 
     ```
-    _cudaCapabilitiesAreJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    _cudaCapabilitiesIncludeJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
     ```
 
     # Inputs
@@ -174,7 +167,8 @@ in
 
     : The list of CUDA capabilities to check
   */
-  _cudaCapabilitiesAreJetson = cudaCapabilities: jetsonSubset cudaCapabilities != [ ];
+  _cudaCapabilitiesIncludeJetson =
+    cudaCapabilities: _cuda.lib.getJetsonCudaCapabilities cudaCapabilities != [ ];
 
   /**
     Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
@@ -185,7 +179,7 @@ in
     # Type
 
     ```
-    _cudaCapabilitiesAreJetsonArch
+    _cudaCapabilitiesIncludeJetsonArch
       :: (archName :: String)
       -> (cudaCapabilities :: [CudaCapability])
       -> Bool
@@ -201,8 +195,9 @@ in
 
     : The list of CUDA capabilities to check
   */
-  _cudaCapabilitiesAreJetsonArch =
-    archName: cudaCapabilities: jetsonArchSubset archName cudaCapabilities != [ ];
+  _cudaCapabilitiesIncludeJetsonArch =
+    archName: cudaCapabilities:
+    _cuda.lib.getJetsonCudaCapabilitiesForArch archName cudaCapabilities != [ ];
 
   /**
     Returns the Jetson capabilities within a list of CUDA capabilities.
@@ -210,26 +205,54 @@ in
     # Type
 
     ```
-    cudaCapabilitiesJetsonSubset :: (cudaCapabilities :: [CudaCapability]) -> [CudaCapability]
+    getJetsonCudaCapabilities :: (cudaCapabilities :: [CudaCapability]) -> [CudaCapability]
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to filter
+  */
+  getJetsonCudaCapabilities =
+    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities;
+
+  /**
+    Returns the Jetson capabilities within a list of CUDA capabilities that belong to the given
+    micro-architecture.
+
+    # Type
+
+    ```
+    getJetsonCudaCapabilitiesForArch
+      :: (archName :: String)
+      -> (cudaCapabilities :: [CudaCapability])
+      -> [CudaCapability]
     ```
 
     # Inputs
 
+    `archName`
+
+    : The micro-architecture name (e.g. `"Ampere"`, `"Blackwell"`)
+
     `cudaCapabilities`
 
     : The list of CUDA capabilities to filter
   */
-  cudaCapabilitiesJetsonSubset = jetsonSubset;
+  getJetsonCudaCapabilitiesForArch =
+    archName: cudaCapabilities:
+    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
 
   /**
     Returns whether a list of CUDA capabilities includes any Jetson capability.
 
-    This is the stable public API for `_cudaCapabilitiesAreJetson`.
+    This is the stable public API for `_cudaCapabilitiesIncludeJetson`.
 
     # Type
 
     ```
-    cudaCapabilitiesAreJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    cudaCapabilitiesIncludeJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
     ```
 
     # Inputs
@@ -238,18 +261,19 @@ in
 
     : The list of CUDA capabilities to check
   */
-  cudaCapabilitiesAreJetson = cudaCapabilities: jetsonSubset cudaCapabilities != [ ];
+  cudaCapabilitiesIncludeJetson =
+    cudaCapabilities: _cuda.lib.getJetsonCudaCapabilities cudaCapabilities != [ ];
 
   /**
     Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
     given micro-architecture.
 
-    This is the stable public API for `_cudaCapabilitiesAreJetsonArch`.
+    This is the stable public API for `_cudaCapabilitiesIncludeJetsonArch`.
 
     # Type
 
     ```
-    cudaCapabilitiesAreJetsonArch
+    cudaCapabilitiesIncludeJetsonArch
       :: (archName :: String)
       -> (cudaCapabilities :: [CudaCapability])
       -> Bool
@@ -265,8 +289,9 @@ in
 
     : The list of CUDA capabilities to check
   */
-  cudaCapabilitiesAreJetsonArch =
-    archName: cudaCapabilities: jetsonArchSubset archName cudaCapabilities != [ ];
+  cudaCapabilitiesIncludeJetsonArch =
+    archName: cudaCapabilities:
+    _cuda.lib.getJetsonCudaCapabilitiesForArch archName cudaCapabilities != [ ];
 
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index cc20fcf10028..b489e93a7776 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -12,17 +12,18 @@
 
   # See ./cuda.nix for documentation.
   inherit (import ./cuda.nix { inherit _cuda lib; })
-    _cudaCapabilitiesAreArchitectureSpecific
-    _cudaCapabilitiesAreFamilySpecific
-    _cudaCapabilitiesAreJetson
-    _cudaCapabilitiesAreJetsonArch
+    _cudaCapabilitiesIncludeArchitectureSpecific
+    _cudaCapabilitiesIncludeFamilySpecific
+    _cudaCapabilitiesIncludeJetson
+    _cudaCapabilitiesIncludeJetsonArch
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
     _mkCudaVariants
     allowUnfreeCudaPredicate
-    cudaCapabilitiesAreJetson
-    cudaCapabilitiesAreJetsonArch
-    cudaCapabilitiesJetsonSubset
+    cudaCapabilitiesIncludeJetson
+    cudaCapabilitiesIncludeJetsonArch
+    getJetsonCudaCapabilities
+    getJetsonCudaCapabilitiesForArch
     ;
 
   # See ./meta.nix for documentation.
