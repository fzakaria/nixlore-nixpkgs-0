From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.buildRedist: match major.minor CUDA variants
Date: Mon, 28 Sep 2026 07:48:31 +0000
Message-ID: <567765.patch.7a109bef650b@nixpkgs.nixlore.dev>
In-Reply-To: <567765@nixpkgs.nixlore.dev>
References: <567765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567765/commits/7a109bef650bfa6faf5e228d787aba0676b55408
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/_cuda/lib/cuda.nix            | 18 ++++++++++++------
 .../cuda-modules/_cuda/lib/default.nix         |  2 +-
 .../cuda-modules/buildRedist/default.nix       | 18 +++++++++++++-----
 pkgs/development/cuda-modules/default.nix      |  1 +
 4 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 2ce8bbcc0d0a..15667283e282 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -73,14 +73,14 @@
     lowerBoundSatisfied && upperBoundSatisfied;
 
   /**
-    Generates a CUDA variant name from a version.
+    Generates CUDA variant names from a version.
 
     NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
 
     # Type
 
     ```
-    _mkCudaVariant :: (version :: String) -> String
+    _mkCudaVariants :: (version :: String) -> [ String ]
     ```
 
     # Inputs
@@ -92,15 +92,21 @@
     # Examples
 
     :::{.example}
-    ## `_cuda.lib._mkCudaVariant` usage examples
+    ## `_cuda.lib._mkCudaVariants` usage examples
 
     ```nix
-    _mkCudaVariant "11.0"
-    => "cuda11"
+    _mkCudaVariants "13.2.2"
+    => [ "cuda13.2.2" "cuda13.2" "cuda13" ]
     ```
     :::
   */
-  _mkCudaVariant = version: "cuda${lib.versions.major version}";
+  _mkCudaVariants =
+    cudaMajorMinorPatchVersion:
+    lib.map (f: "cuda" + (f cudaMajorMinorPatchVersion)) [
+      lib.id
+      lib.versions.majorMinor
+      lib.versions.major
+    ];
 
   /**
     A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index 53ee8a1247a3..3efe83316499 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -14,7 +14,7 @@
   inherit (import ./cuda.nix { inherit _cuda lib; })
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
-    _mkCudaVariant
+    _mkCudaVariants
     allowUnfreeCudaPredicate
     ;
 
diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index dba14cd7c27c..bdf8a75494a1 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -6,6 +6,7 @@
   autoAddDriverRunpath,
   autoPatchelfHook,
   backendStdenv,
+  cudaMajorMinorPatchVersion,
   cudaMajorMinorVersion,
   cudaMajorVersion,
   cudaNamePrefix,
@@ -21,7 +22,7 @@
 }:
 let
   inherit (backendStdenv) hostRedistSystem;
-  inherit (_cuda.lib) getNixSystems _mkCudaVariant mkRedistUrl;
+  inherit (_cuda.lib) getNixSystems _mkCudaVariants mkRedistUrl;
   inherit (lib.attrsets)
     foldlAttrs
     getDev
@@ -70,7 +71,7 @@ let
 
   getSupportedReleases =
     let
-      desiredCudaVariant = _mkCudaVariant cudaMajorVersion;
+      desiredCudaVariants = _mkCudaVariants cudaMajorMinorPatchVersion;
     in
     release:
     # Always show preference to the "source", then "linux-all" redistSystem if they are available, as they are
@@ -92,9 +93,16 @@ let
         acc
         # If the value is an attribute, and when hasCudaVariants is true it has the relevant CUDA variant,
         # then add it to the set.
-        // optionalAttrs (isAttrs value && (hasCudaVariants -> hasAttr desiredCudaVariant value)) {
-          ${name} = value.${desiredCudaVariant} or value;
-        }
+        // (
+          let
+            desiredCudaVariant = findFirst (
+              variant: isAttrs value && hasAttr variant value
+            ) null desiredCudaVariants;
+          in
+          optionalAttrs (isAttrs value && (hasCudaVariants -> desiredCudaVariant != null)) {
+            ${name} = if desiredCudaVariant == null then value else value.${desiredCudaVariant};
+          }
+        )
       ) { } release;
 
   getPreferredRelease =
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 2acd56edef5f..714921dc479d 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -146,6 +146,7 @@ let
         inherit (finalCudaPackages)
           autoAddCudaCompatRunpath
           backendStdenv
+          cudaMajorMinorPatchVersion
           cudaMajorMinorVersion
           cudaMajorVersion
           cudaNamePrefix
