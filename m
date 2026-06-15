From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cuda-modules: use jetson predicate, drop unused arch helpers
Date: Mon, 15 Jun 2026 19:38:50 +0000
Message-ID: <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065/commits/ef84f974a5d7c11c5b2729a9b968f205c151a425
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refactor introduced _cudaCapabilitiesIncludeJetson but never consumed
it, and added per-architecture helpers that nothing uses. Wire the predicate
into the hasJetsonCudaCapability consumer and drop those arch helpers.
---
 .../cuda-modules/_cuda/db/default.nix         | 18 ------
 .../cuda-modules/_cuda/lib/cuda.nix           | 56 -------------------
 .../cuda-modules/_cuda/lib/default.nix        |  2 -
 pkgs/top-level/cuda-packages.nix              |  4 +-
 4 files changed, 1 insertion(+), 79 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index 7df06ff4ab6e..d1a2a4d7010b 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -115,22 +115,4 @@ bootstrapData
   jetsonCudaCapabilities = lib.filter (
     cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.isJetson
   ) db.allSortedCudaCapabilities;
-
-  /**
-    Mapping of CUDA micro-architecture name to Jetson capabilities belonging to that
-    micro-architecture.
-
-    This is a Jetson-only subset of `cudaArchNameToCapabilities`: only architectures that have at
-    least one Jetson capability appear as keys, and their values contain only the Jetson
-    capabilities for that architecture.
-
-    # Type
-
-    ```
-    cudaArchNameToJetsonCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
-    ```
-  */
-  cudaArchNameToJetsonCapabilities = lib.groupBy (
-    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
-  ) db.jetsonCudaCapabilities;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 30c22a0a8659..e84e2f8ea8cd 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -170,35 +170,6 @@
   _cudaCapabilitiesIncludeJetson =
     cudaCapabilities: _cuda.lib.getJetsonCudaCapabilities cudaCapabilities != [ ];
 
-  /**
-    Returns whether a list of CUDA capabilities includes any Jetson capability belonging to the
-    given micro-architecture.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _cudaCapabilitiesIncludeJetsonArch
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
-  _cudaCapabilitiesIncludeJetsonArch =
-    archName: cudaCapabilities:
-    _cuda.lib.getJetsonCudaCapabilitiesForArch archName cudaCapabilities != [ ];
-
   /**
     Returns the Jetson capabilities within a list of CUDA capabilities.
 
@@ -217,33 +188,6 @@
   getJetsonCudaCapabilities =
     cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities;
 
-  /**
-    Returns the Jetson capabilities within a list of CUDA capabilities that belong to the given
-    micro-architecture.
-
-    # Type
-
-    ```
-    getJetsonCudaCapabilitiesForArch
-      :: (archName :: String)
-      -> (cudaCapabilities :: [CudaCapability])
-      -> [CudaCapability]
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
-    : The list of CUDA capabilities to filter
-  */
-  getJetsonCudaCapabilitiesForArch =
-    archName: cudaCapabilities:
-    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
-
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
 
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index bab6a54c527e..7f87b2c13656 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -15,13 +15,11 @@
     _cudaCapabilitiesIncludeArchitectureSpecific
     _cudaCapabilitiesIncludeFamilySpecific
     _cudaCapabilitiesIncludeJetson
-    _cudaCapabilitiesIncludeJetsonArch
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
     _mkCudaVariants
     allowUnfreeCudaPredicate
     getJetsonCudaCapabilities
-    getJetsonCudaCapabilitiesForArch
     ;
 
   # See ./meta.nix for documentation.
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 27a4fc11a914..6aa02c464d89 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -13,9 +13,7 @@ let
   # are supported by its CUDA version. Doing so would cause evaluation of every package set to fail when any package
   # set does not support the requested capabilities, since the manifests of each package set are compared against
   # those of the default package set. The default capabilities never include Jetson capabilities.
-  hasJetsonCudaCapability = lib.any (
-    cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.isJetson or false
-  ) (config.cudaCapabilities or [ ]);
+  hasJetsonCudaCapability = _cuda.lib._cudaCapabilitiesIncludeJetson (config.cudaCapabilities or [ ]);
 
   mkCudaPackages =
     manifestVersions:
