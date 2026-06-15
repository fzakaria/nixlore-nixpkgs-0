From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cuda-modules: refactor capability categorization out of backendStdenv
Date: Mon, 15 Jun 2026 19:38:46 +0000
Message-ID: <532065.patch.4194a96ac2df@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065/commits/4194a96ac2dfe99929692a2b644b42aa1dfe55bb
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to categorize CUDA capabilities according to various criteria (e.g. whether they are architecture-specific, family-specific, or Jetson-specific) in order to enable more fine-grained filtering of capabilities in the backend and elsewhere.

Currently, the logic for determining these categories is implemented as inline let-bindings in backendStdenv/default.nix, which makes it difficult to reuse this categorization logic elsewhere (e.g. in out-of-tree consumers).

This change moves the the three inline filter computations that were local let-bindings in backendStdenv/default.nix into _cuda.db, alongside allSortedCudaCapabilities and cudaArchNameToCapabilities.

Also add the corresponding _- prefixed functions to _cuda.lib for internal use within cuda-modules.
---
 .../cuda-modules/_cuda/db/default.nix         | 57 ++++++++++++
 .../cuda-modules/_cuda/lib/cuda.nix           | 92 +++++++++++++++++++
 .../cuda-modules/_cuda/lib/default.nix        |  4 +
 .../cuda-modules/backendStdenv/default.nix    | 23 ++---
 4 files changed, 161 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index 0b25cf07d54e..7df06ff4ab6e 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -76,4 +76,61 @@ bootstrapData
   cudaArchNameToCapabilities = lib.groupBy (
     cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
   ) db.allSortedCudaCapabilities;
+
+  /**
+    All architecture-specific CUDA capabilities, sorted by version.
+
+    # Type
+
+    ```
+    architectureSpecificCudaCapabilities :: [CudaCapability]
+    ```
+  */
+  architectureSpecificCudaCapabilities = lib.filter (
+    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.isArchitectureSpecific
+  ) db.allSortedCudaCapabilities;
+
+  /**
+    All family-specific CUDA capabilities, sorted by version.
+
+    # Type
+
+    ```
+    familySpecificCudaCapabilities :: [CudaCapability]
+    ```
+  */
+  familySpecificCudaCapabilities = lib.filter (
+    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.isFamilySpecific
+  ) db.allSortedCudaCapabilities;
+
+  /**
+    All Jetson CUDA capabilities, sorted by version.
+
+    # Type
+
+    ```
+    jetsonCudaCapabilities :: [CudaCapability]
+    ```
+  */
+  jetsonCudaCapabilities = lib.filter (
+    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.isJetson
+  ) db.allSortedCudaCapabilities;
+
+  /**
+    Mapping of CUDA micro-architecture name to Jetson capabilities belonging to that
+    micro-architecture.
+
+    This is a Jetson-only subset of `cudaArchNameToCapabilities`: only architectures that have at
+    least one Jetson capability appear as keys, and their values contain only the Jetson
+    capabilities for that architecture.
+
+    # Type
+
+    ```
+    cudaArchNameToJetsonCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
+    ```
+  */
+  cudaArchNameToJetsonCapabilities = lib.groupBy (
+    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
+  ) db.jetsonCudaCapabilities;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index b0c3bdfc923d..83f39b0c45e3 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -108,6 +108,98 @@
       lib.versions.major
     ];
 
+  /**
+    Returns whether a list of CUDA capabilities includes any architecture-specific capability.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilitiesAreArchitectureSpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to check
+  */
+  _cudaCapabilitiesAreArchitectureSpecific =
+    cudaCapabilities:
+    lib.intersectLists _cuda.db.architectureSpecificCudaCapabilities cudaCapabilities != [ ];
+
+  /**
+    Returns whether a list of CUDA capabilities includes any family-specific capability.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilitiesAreFamilySpecific :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to check
+  */
+  _cudaCapabilitiesAreFamilySpecific =
+    cudaCapabilities:
+    lib.intersectLists _cuda.db.familySpecificCudaCapabilities cudaCapabilities != [ ];
+
+  /**
+    Returns whether a list of CUDA capabilities includes any Jetson capability.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilitiesAreJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The list of CUDA capabilities to check
+  */
+  _cudaCapabilitiesAreJetson =
+    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities != [ ];
+
+  /**
+    Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
+    given micro-architecture.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilitiesAreJetsonArch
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
+  _cudaCapabilitiesAreJetsonArch =
+    archName: cudaCapabilities:
+    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities
+    != [ ];
+
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
 
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index be5bbc68fde9..f71435de74fc 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -12,6 +12,10 @@
 
   # See ./cuda.nix for documentation.
   inherit (import ./cuda.nix { inherit _cuda lib; })
+    _cudaCapabilitiesAreArchitectureSpecific
+    _cudaCapabilitiesAreFamilySpecific
+    _cudaCapabilitiesAreJetson
+    _cudaCapabilitiesAreJetsonArch
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
     _mkCudaVariants
diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix
index 5c07960d46b3..58949b9e40d5 100644
--- a/pkgs/development/cuda-modules/backendStdenv/default.nix
+++ b/pkgs/development/cuda-modules/backendStdenv/default.nix
@@ -20,7 +20,14 @@ let
     toJSON
     toString
     ;
-  inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
+  inherit (_cuda.db)
+    allSortedCudaCapabilities
+    architectureSpecificCudaCapabilities
+    cudaCapabilityToInfo
+    familySpecificCudaCapabilities
+    jetsonCudaCapabilities
+    nvccCompatibilities
+    ;
   inherit (_cuda.lib)
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
@@ -46,20 +53,6 @@ let
     ;
   inherit (lib.versions) major;
 
-  # NOTE: By virtue of processing a sorted list (allSortedCudaCapabilities), our groups will be sorted.
-
-  architectureSpecificCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isArchitectureSpecific
-  ) allSortedCudaCapabilities;
-
-  familySpecificCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isFamilySpecific
-  ) allSortedCudaCapabilities;
-
-  jetsonCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isJetson
-  ) allSortedCudaCapabilities;
-
   passthruExtra = {
     nvccHostCCMatchesStdenvCC = backendStdenv.cc == stdenv.cc;
 
