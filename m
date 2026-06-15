From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cuda-modules: no guarantee of stability
Date: Mon, 15 Jun 2026 19:38:49 +0000
Message-ID: <532065.patch.e986b50d9b3a@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065/commits/e986b50d9b3acf5c848ceb7679b4116aa46150ea
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/_cuda/db/default.nix         | 13 -----
 .../cuda-modules/_cuda/lib/cuda.nix           | 49 -------------------
 .../cuda-modules/_cuda/lib/default.nix        |  2 -
 3 files changed, 64 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index 478256920d2a..7df06ff4ab6e 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -133,17 +133,4 @@ bootstrapData
   cudaArchNameToJetsonCapabilities = lib.groupBy (
     cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
   ) db.jetsonCudaCapabilities;
-
-  /**
-    The micro-architecture names that have at least one Jetson capability.
-
-    This is the set of valid `archName` values for `_cuda.lib.cudaCapabilitiesIncludeJetsonArch`.
-
-    # Type
-
-    ```
-    jetsonArchNames :: [String]
-    ```
-  */
-  jetsonArchNames = lib.attrNames db.cudaArchNameToJetsonCapabilities;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 02fc8e8b1e05..30c22a0a8659 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -244,55 +244,6 @@
     archName: cudaCapabilities:
     lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
 
-  /**
-    Returns whether a list of CUDA capabilities includes any Jetson capability.
-
-    This is the stable public API for `_cudaCapabilitiesIncludeJetson`.
-
-    # Type
-
-    ```
-    cudaCapabilitiesIncludeJetson :: (cudaCapabilities :: [CudaCapability]) -> Bool
-    ```
-
-    # Inputs
-
-    `cudaCapabilities`
-
-    : The list of CUDA capabilities to check
-  */
-  cudaCapabilitiesIncludeJetson =
-    cudaCapabilities: _cuda.lib.getJetsonCudaCapabilities cudaCapabilities != [ ];
-
-  /**
-    Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
-    given micro-architecture.
-
-    This is the stable public API for `_cudaCapabilitiesIncludeJetsonArch`.
-
-    # Type
-
-    ```
-    cudaCapabilitiesIncludeJetsonArch
-      :: (archName :: String)
-      -> (cudaCapabilities :: [CudaCapability])
-      -> Bool
-    ```
-
-    # Inputs
-
-    `archName`
-
-    : The micro-architecture name (e.g. `"Ampere"`, `"Blackwell"`)
-
-    `cudaCapabilities`
-
-    : The list of CUDA capabilities to check
-  */
-  cudaCapabilitiesIncludeJetsonArch =
-    archName: cudaCapabilities:
-    _cuda.lib.getJetsonCudaCapabilitiesForArch archName cudaCapabilities != [ ];
-
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
 
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index b489e93a7776..bab6a54c527e 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -20,8 +20,6 @@
     _cudaCapabilityIsSupported
     _mkCudaVariants
     allowUnfreeCudaPredicate
-    cudaCapabilitiesIncludeJetson
-    cudaCapabilitiesIncludeJetsonArch
     getJetsonCudaCapabilities
     getJetsonCudaCapabilitiesForArch
     ;
