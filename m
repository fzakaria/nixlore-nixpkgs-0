From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cuda-modules: express package problems via meta.problems
Date: Fri, 19 Jun 2026 04:29:36 +0000
Message-ID: <533181.patch.10841d384bac@nixpkgs.nixlore.dev>
In-Reply-To: <533181@nixpkgs.nixlore.dev>
References: <533181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533181/commits/10841d384bac66c0c1a24de868c5832631bf6709
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the CUDA-specific `brokenAssertions`/`platformAssertions` lists
and the `_mkMetaBroken`/`_mkMetaBadPlatforms` helpers with named
`meta.problems` entries. Failed platform assertions become `unsupported`
problems and failed broken assertions become `broken` problems. Remove
the now-unused `_evaluateAssertions` and `_mkMissingPackagesAssertions`
helpers.

`buildRedist` keeps `meta.platforms` for coarse Nix system availability
and reports an `unsupported` problem when the selected redistribution
system is not supported, since several redistribution systems can map to
the same Nix system.

Derivations that copied `meta.badPlatforms` from a CUDA package (the
gpuCheck tests, nccl-ep, and nccl4py) now copy `meta.problems` instead.
release-cuda.nix also excludes jobs with `unsupported` problems, because
release-lib evaluates with `allowUnsupportedSystem`, so job selection
stays the same as when it relied on `meta.badPlatforms`.

Assisted-by: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/_cuda/lib/assertions.nix     |  90 -----------
 .../cuda-modules/_cuda/lib/default.nix        |   8 -
 .../cuda-modules/_cuda/lib/meta.nix           |  78 ---------
 .../cuda-modules/buildRedist/default.nix      | 148 ++++++++++--------
 .../cuda-modules/packages/cuco.nix            |  27 ++--
 .../cuda-modules/packages/cuda_crt.nix        |  34 ++--
 .../cuda-modules/packages/cuda_gdb.nix        |   8 -
 .../cuda-modules/packages/cuda_nvcc.nix       |  25 +--
 .../cuda-modules/packages/cudnn.nix           | 148 +++++++++---------
 .../cuda-modules/packages/cudnn_jit.nix       |  21 +--
 .../cuda-modules/packages/cuquantum.nix       |  34 ++--
 .../cuda-modules/packages/cutlass.nix         |  22 ++-
 .../cuda-modules/packages/gdrcopy.nix         |   2 -
 .../cuda-modules/packages/libcublasmp.nix     |  59 +++----
 .../cuda-modules/packages/libcudla.nix        |  14 +-
 .../cuda-modules/packages/libcudss.nix        |  21 +--
 .../cuda-modules/packages/libcusolvermp.nix   |  93 ++++++-----
 .../cuda-modules/packages/libcusparse_lt.nix  |  44 +++---
 .../cuda-modules/packages/libcutensor.nix     |  34 ++--
 .../cuda-modules/packages/libnpp_plus.nix     |  27 ++--
 .../cuda-modules/packages/libnvjpeg_2k.nix    |  21 +--
 .../cuda-modules/packages/libnvshmem.nix      |  18 +--
 .../cuda-modules/packages/libnvtiff.nix       |  21 +--
 .../cuda-modules/packages/mathdx.nix          |   2 +-
 .../cuda-modules/packages/nccl-ep.nix         |   2 +-
 .../cuda-modules/packages/nccl-tests.nix      |  23 +--
 .../cuda-modules/packages/nccl.nix            |  21 ++-
 .../cuda-modules/packages/nsight_compute.nix  |  25 +--
 .../cuda-modules/packages/nsight_systems.nix  |  37 +++--
 .../cuda-modules/packages/nvcomp/package.nix  |  23 +--
 .../cuda-modules/packages/raft.nix            |  27 ++--
 .../development/cuda-modules/packages/rmm.nix |  14 +-
 .../cuda-modules/packages/tensorrt.nix        | 100 +++++++-----
 .../packages/tests/redists-installed.nix      |  23 ++-
 .../python-modules/nccl4py/default.nix        |   2 +-
 .../python-modules/tensorrt/default.nix       |   3 +-
 pkgs/top-level/release-cuda.nix               |  22 ++-
 37 files changed, 602 insertions(+), 719 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/lib/meta.nix

diff --git a/pkgs/development/cuda-modules/_cuda/lib/assertions.nix b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
index 3f2cc897fc54..50e907bcfbb4 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
@@ -1,28 +1,5 @@
 { _cuda, lib }:
 {
-  /**
-    Evaluate assertions and add error context to return value.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _evaluateAssertions
-      :: (assertions :: List { assertion :: Bool, message :: String })
-      -> Bool
-    ```
-  */
-  _evaluateAssertions =
-    assertions:
-    let
-      failedAssertionsString = _cuda.lib._mkFailedAssertionsString assertions;
-    in
-    if failedAssertionsString == "" then
-      true
-    else
-      lib.addErrorContext "with failed assertions:${failedAssertionsString}" false;
-
   /**
     Function to generate a string of failed assertions.
 
@@ -69,71 +46,4 @@
     { assertion, message }:
     failedAssertionsString + lib.optionalString (!assertion) ("\n- " + message)
   ) "";
-
-  /**
-    Utility function to generate assertions for missing packages.
-
-    Used to mark a package as unsupported if any of its required packages are missing (null).
-
-    Expects a set of attributes.
-
-    Most commonly used in overrides files on a callPackage-provided attribute set of packages.
-
-    NOTE: We typically use platformAssertions instead of brokenAssertions because the presence of packages set to null
-    means evaluation will fail if package attributes are accessed without checking for null first. OfBorg evaluation
-    sets allowBroken to true, which means we can't rely on brokenAssertions to prevent evaluation of a package with
-    missing dependencies.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _mkMissingPackagesAssertions
-      :: (attrs :: AttrSet)
-      -> (assertions :: List { assertion :: Bool, message :: String })
-    ```
-
-    # Inputs
-
-    `attrs`
-
-    : The attributes to check for null
-
-    # Examples
-
-    :::{.example}
-    ## `_cuda.lib._mkMissingPackagesAssertions` usage examples
-
-    ```nix
-    {
-      lib,
-      libcal ? null,
-      libcublas,
-      utils,
-    }:
-    let
-      inherit (lib.attrsets) recursiveUpdate;
-      inherit (_cuda.lib) _mkMissingPackagesAssertions;
-    in
-    prevAttrs: {
-      passthru = prevAttrs.passthru or { } // {
-        platformAssertions =
-          prevAttrs.passthru.platformAssertions or [ ]
-          ++ _mkMissingPackagesAssertions { inherit libcal; };
-      };
-    }
-    ```
-    :::
-  */
-  _mkMissingPackagesAssertions = lib.flip lib.pipe [
-    # Take the attributes that are null.
-    (lib.filterAttrs (_: value: value == null))
-    lib.attrNames
-    # Map them to assertions.
-    (lib.map (name: {
-      message = "${name} is available";
-      assertion = false;
-    }))
-  ];
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index be5bbc68fde9..11a38e691f27 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -5,9 +5,7 @@
 {
   # See ./assertions.nix for documentation.
   inherit (import ./assertions.nix { inherit _cuda lib; })
-    _evaluateAssertions
     _mkFailedAssertionsString
-    _mkMissingPackagesAssertions
     ;
 
   # See ./cuda.nix for documentation.
@@ -18,12 +16,6 @@
     allowUnfreeCudaPredicate
     ;
 
-  # See ./meta.nix for documentation.
-  inherit (import ./meta.nix { inherit _cuda lib; })
-    _mkMetaBadPlatforms
-    _mkMetaBroken
-    ;
-
   # See ./redist.nix for documentation.
   inherit (import ./redist.nix { inherit _cuda lib; })
     _getJetsonMinSbsaCapability
diff --git a/pkgs/development/cuda-modules/_cuda/lib/meta.nix b/pkgs/development/cuda-modules/_cuda/lib/meta.nix
deleted file mode 100644
index 7adc36474935..000000000000
--- a/pkgs/development/cuda-modules/_cuda/lib/meta.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ _cuda, lib }:
-{
-  /**
-    Returns a list of bad platforms for a given package if assertsions in `finalAttrs.passthru.platformAssertions`
-    fail, optionally logging evaluation warnings with `builtins.traceVerbose` for each reason.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    NOTE: This function requires `finalAttrs.passthru.platformAssertions` to be a list of assertions and
-    `finalAttrs.finalPackage.name` and `finalAttrs.finalPackage.stdenv` to be available.
-
-    # Type
-
-    ```
-    _mkMetaBadPlatforms :: (finalAttrs :: AttrSet) -> List String
-    ```
-
-    # Inputs
-
-    `finalAttrs`
-
-    : The final attributes of the package
-  */
-  _mkMetaBadPlatforms =
-    finalAttrs:
-    let
-      failedAssertionsString = _cuda.lib._mkFailedAssertionsString finalAttrs.passthru.platformAssertions;
-      hasFailedAssertions = failedAssertionsString != "";
-      finalStdenv = finalAttrs.finalPackage.stdenv;
-      badPlatforms = lib.optionals hasFailedAssertions (
-        lib.unique [
-          finalStdenv.buildPlatform.system
-          finalStdenv.hostPlatform.system
-          finalStdenv.targetPlatform.system
-        ]
-      );
-      handle =
-        if hasFailedAssertions then
-          builtins.traceVerbose "Package ${finalAttrs.finalPackage.name} is unsupported on this platform due to the following failed assertions:${failedAssertionsString}"
-        else
-          lib.id;
-    in
-    handle badPlatforms;
-
-  /**
-    Returns a boolean indicating whether the package is broken as a result of `finalAttrs.passthru.brokenAssertions`,
-    optionally logging evaluation warnings with `builtins.traceVerbose` for each reason.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    NOTE: This function requires `finalAttrs.passthru.brokenAssertions` to be a list of assertions and
-    `finalAttrs.finalPackage.name` to be available.
-
-    # Type
-
-    ```
-    _mkMetaBroken :: (finalAttrs :: AttrSet) -> Bool
-    ```
-
-    # Inputs
-
-    `finalAttrs`
-
-    : The final attributes of the package
-  */
-  _mkMetaBroken =
-    finalAttrs:
-    let
-      failedAssertionsString = _cuda.lib._mkFailedAssertionsString finalAttrs.passthru.brokenAssertions;
-      hasFailedAssertions = failedAssertionsString != "";
-      handle =
-        if hasFailedAssertions then
-          builtins.traceVerbose "Package ${finalAttrs.finalPackage.name} is marked as broken due to the following failed assertions:${failedAssertionsString}"
-        else
-          lib.id;
-    in
-    handle hasFailedAssertions;
-}
diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index 0e2fd8cb5c29..70f0c696f703 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -39,7 +39,7 @@ let
     unique
     ;
   inherit (lib.trivial) mapNullable pipe;
-  inherit (_cuda.lib) _mkMetaBadPlatforms _mkMetaBroken _redistSystemIsSupported;
+  inherit (_cuda.lib) _redistSystemIsSupported;
   inherit (lib)
     licenses
     sourceTypes
@@ -120,8 +120,6 @@ extendMkDerivation {
     "release"
 
     # Misc
-    "brokenAssertions"
-    "platformAssertions"
     "expectedOutputs"
     "outputToPatterns"
     "outputNameVarFallbacks"
@@ -156,10 +154,6 @@ extendMkDerivation {
       passthru ? { },
       meta ? { },
 
-      # Misc
-      brokenAssertions ? [ ],
-      platformAssertions ? [ ],
-
       # Order is important here so we use a list.
       expectedOutputs ? [
         "out"
@@ -406,66 +400,6 @@ extendMkDerivation {
         # Taken and modified from:
         # https://github.com/NixOS/nixpkgs/blob/fe5e11faed6241aacf7220436088789287507494/pkgs/build-support/setup-hooks/multiple-outputs.sh#L45-L62
         inherit outputNameVarFallbacks;
-
-        # brokenAssertions :: [Attrs]
-        # Used by mkMetaBroken to set `meta.broken`.
-        # Example: Broken on a specific version of CUDA or when a dependency has a specific version.
-        # NOTE: Do not use this when a broken assertion means evaluation will fail! For example, if
-        # a package is missing and is required for the build -- that should go in platformAssertions,
-        # because attempts to access attributes on the package will cause evaluation errors.
-        brokenAssertions = [
-          {
-            message = "lib output precedes static output";
-            assertion =
-              let
-                libIndex = findFirstIndex (x: x == "lib") null finalAttrs.outputs;
-                staticIndex = findFirstIndex (x: x == "static") null finalAttrs.outputs;
-              in
-              libIndex == null || staticIndex == null || libIndex < staticIndex;
-          }
-          {
-            # NOTE: We cannot (easily) check that all expected outputs have a corresponding outputNameVar attribute in
-            # finalAttrs because of the presence of attributes which use the "output" prefix but are not outputNameVars
-            # (e.g., outputChecks and outputName).
-            message = "outputNameVarFallbacks is a super set of expectedOutputs";
-            assertion =
-              subtractLists (map mkOutputNameVar finalAttrs.passthru.expectedOutputs) (
-                attrNames finalAttrs.passthru.outputNameVarFallbacks
-              ) == [ ];
-          }
-          {
-            message = "outputToPatterns is a super set of expectedOutputs";
-            assertion =
-              subtractLists finalAttrs.passthru.expectedOutputs (attrNames finalAttrs.passthru.outputToPatterns)
-              == [ ];
-          }
-          {
-            message = "propagatedBuildOutputs is a subset of outputs";
-            assertion = subtractLists finalAttrs.outputs finalAttrs.propagatedBuildOutputs == [ ];
-          }
-        ]
-        ++ brokenAssertions;
-
-        # platformAssertions :: [Attrs]
-        # Used by mkMetaBadPlatforms to set `meta.badPlatforms`.
-        # Example: Broken on a specific system when some condition is met, like targeting Jetson or
-        # a required package missing.
-        # NOTE: Use this when a failed assertion means evaluation can fail!
-        platformAssertions =
-          let
-            isSupportedRedistSystem = _redistSystemIsSupported hostRedistSystem finalAttrs.passthru.supportedRedistSystems;
-          in
-          [
-            {
-              message = "src is null if and only if hostRedistSystem is unsupported";
-              assertion = (finalAttrs.src == null) == !isSupportedRedistSystem;
-            }
-            {
-              message = "hostRedistSystem (${hostRedistSystem}) is supported (${builtins.toJSON finalAttrs.passthru.supportedRedistSystems})";
-              assertion = isSupportedRedistSystem;
-            }
-          ]
-          ++ platformAssertions;
       };
 
       meta = meta // {
@@ -473,9 +407,85 @@ extendMkDerivation {
           By downloading and using this package you accept the terms and conditions of the associated license(s).
         '';
         sourceProvenance = meta.sourceProvenance or [ sourceTypes.binaryNativeCode ];
+
+        # `meta.platforms` represents coarse Nix system availability. Multiple redistribution systems may map to the
+        # same Nix system, so support for the selected redistribution system is represented by an explicit problem
+        # below.
         platforms = finalAttrs.passthru.supportedNixSystems;
-        broken = _mkMetaBroken finalAttrs;
-        badPlatforms = _mkMetaBadPlatforms finalAttrs;
+
+        # Internal packaging invariants. These are Nixpkgs-side bugs if violated, so they are
+        # "broken"-kind problems. Downstream packages contribute their own entries via `meta.problems`.
+        problems =
+          let
+            isHostRedistSystemSupported = _redistSystemIsSupported hostRedistSystem finalAttrs.passthru.supportedRedistSystems;
+          in
+          (meta.problems or { })
+          //
+            optionalAttrs
+              (
+                let
+                  libIndex = findFirstIndex (x: x == "lib") null finalAttrs.outputs;
+                  staticIndex = findFirstIndex (x: x == "static") null finalAttrs.outputs;
+                in
+                !(libIndex == null || staticIndex == null || libIndex < staticIndex)
+              )
+              {
+                libAfterStatic = {
+                  kind = "broken";
+                  message = "the lib output must precede the static output.";
+                };
+              }
+          # NOTE: We cannot (easily) check that all expected outputs have a corresponding outputNameVar attribute in
+          # finalAttrs because of the presence of attributes which use the "output" prefix but are not outputNameVars
+          # (e.g., outputChecks and outputName).
+          //
+            optionalAttrs
+              (
+                subtractLists (map mkOutputNameVar finalAttrs.passthru.expectedOutputs) (
+                  attrNames finalAttrs.passthru.outputNameVarFallbacks
+                ) != [ ]
+              )
+              {
+                missingOutputNameVarFallbacks = {
+                  kind = "broken";
+                  message = "outputNameVarFallbacks must be a superset of expectedOutputs.";
+                };
+              }
+          //
+            optionalAttrs
+              (
+                subtractLists finalAttrs.passthru.expectedOutputs (attrNames finalAttrs.passthru.outputToPatterns)
+                != [ ]
+              )
+              {
+                missingOutputToPatterns = {
+                  kind = "broken";
+                  message = "outputToPatterns must be a superset of expectedOutputs.";
+                };
+              }
+          // optionalAttrs (subtractLists finalAttrs.outputs finalAttrs.propagatedBuildOutputs != [ ]) {
+            unknownPropagatedBuildOutputs = {
+              kind = "broken";
+              message = "propagatedBuildOutputs must be a subset of outputs.";
+            };
+          }
+          # The selected redistribution system may be unavailable even when another redistribution system maps to the
+          # same Nix system and therefore appears in `meta.platforms`.
+          // optionalAttrs (!isHostRedistSystemSupported) {
+            unsupportedRedistSystem = {
+              kind = "unsupported";
+              message =
+                "the selected redistribution system (${hostRedistSystem}) is not supported"
+                + " (${builtins.toJSON finalAttrs.passthru.supportedRedistSystems}).";
+            };
+          }
+          # Internal consistency check: `src` is null exactly when the host redist system is unsupported.
+          // optionalAttrs ((finalAttrs.src == null) != !isHostRedistSystemSupported) {
+            srcNullMismatch = {
+              kind = "broken";
+              message = "src must be null if and only if hostRedistSystem is unsupported.";
+            };
+          };
         downloadPage =
           meta.downloadPage
             or "https://developer.download.nvidia.com/compute/${finalAttrs.passthru.redistName}/redist/${finalAttrs.pname}";
diff --git a/pkgs/development/cuda-modules/packages/cuco.nix b/pkgs/development/cuda-modules/packages/cuco.nix
index 78e98661143e..3632a14a905b 100644
--- a/pkgs/development/cuda-modules/packages/cuco.nix
+++ b/pkgs/development/cuda-modules/packages/cuco.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   addDriverRunpath,
   backendStdenv,
   catch2_3,
@@ -80,17 +79,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     };
 
     updateScript = unstableGitUpdater { branch = "dev"; };
-    platformAssertions = [
-      {
-        message = "cuCollections requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "13.4";
-      }
-      # https://github.com/NVIDIA/cuCollections#requirements
-      {
-        message = "cuCollections supports CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-        assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
-      }
-    ];
   };
 
   meta = {
@@ -101,7 +89,20 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    problems =
+      lib.optionalAttrs (!(cudaAtLeast "13.4")) {
+        cudaTooOld = {
+          kind = "unsupported";
+          message = "cuCollections requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion}).";
+        };
+      }
+      # https://github.com/NVIDIA/cuCollections#requirements
+      // lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities) {
+        capabilityBelow70 = {
+          kind = "unsupported";
+          message = "cuCollections requires CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+        };
+      };
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
   };
diff --git a/pkgs/development/cuda-modules/packages/cuda_crt.nix b/pkgs/development/cuda-modules/packages/cuda_crt.nix
index f8ee427fbed1..68f36c6e4d2d 100644
--- a/pkgs/development/cuda-modules/packages/cuda_crt.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_crt.nix
@@ -36,22 +36,24 @@ buildRedist {
         "__func__(float rsqrtf(const float a) throw())"
   '';
 
-  brokenAssertions = [
-    # TODO(@connorbaker): Build fails on x86 when using pkgsLLVM.
-    #  .../include/crt/host_defines.h:67:2:
-    #  error: "libc++ is not supported on x86 system"
-    #
-    #     67 | #error "libc++ is not supported on x86 system"
-    #        |  ^
-    #
-    #  1 error generated.
-    #
-    #  # --error 0x1 --
-    {
-      message = "cannot use libc++ on x86_64-linux";
-      assertion = backendStdenv.hostNixSystem == "x86_64-linux" -> backendStdenv.cc.libcxx == null;
-    }
-  ];
+  # TODO(@connorbaker): Build fails on x86 when using pkgsLLVM.
+  #  .../include/crt/host_defines.h:67:2:
+  #  error: "libc++ is not supported on x86 system"
+  #
+  #     67 | #error "libc++ is not supported on x86 system"
+  #        |  ^
+  #
+  #  1 error generated.
+  #
+  #  # --error 0x1 --
+  meta.problems =
+    lib.optionalAttrs (backendStdenv.hostNixSystem == "x86_64-linux" && backendStdenv.cc.libcxx != null)
+      {
+        libcxxOnX86 = {
+          kind = "broken";
+          message = "cannot use libc++ on x86_64-linux.";
+        };
+      };
 
   # There's a comment with a reference to /usr
   allowFHSReferences = true;
diff --git a/pkgs/development/cuda-modules/packages/cuda_gdb.nix b/pkgs/development/cuda-modules/packages/cuda_gdb.nix
index 8dc2812fd325..c3cb1e46ed64 100644
--- a/pkgs/development/cuda-modules/packages/cuda_gdb.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_gdb.nix
@@ -50,14 +50,6 @@ buildRedist {
     popd >/dev/null
   '';
 
-  brokenAssertions = [
-    {
-      # TODO(@connorbaker): Figure out which are supported.
-      message = "python 3 version is supported";
-      assertion = true;
-    }
-  ];
-
   meta = {
     description = "NVIDIA tool for debugging CUDA applications on Linux and QNX systems";
     longDescription = ''
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
index a29f76a9500d..290d14fe57f0 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   backendStdenv,
   buildRedist,
   setupCudaHook,
@@ -234,7 +233,11 @@ buildRedist (finalAttrs: {
       ''
     );
 
-  brokenAssertions = [
+  meta = {
+    description = "CUDA compiler driver";
+    homepage = "https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc";
+    mainProgram = "nvcc";
+
     # TODO(@connorbaker): Build fails on x86 when using pkgsLLVM.
     #  .../include/crt/host_defines.h:67:2:
     #  error: "libc++ is not supported on x86 system"
@@ -245,15 +248,13 @@ buildRedist (finalAttrs: {
     #  1 error generated.
     #
     #  # --error 0x1 --
-    {
-      message = "cannot use libc++ on x86_64-linux";
-      assertion = backendStdenv.hostNixSystem == "x86_64-linux" -> backendStdenv.cc.libcxx == null;
-    }
-  ];
-
-  meta = {
-    description = "CUDA compiler driver";
-    homepage = "https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc";
-    mainProgram = "nvcc";
+    problems =
+      lib.optionalAttrs (backendStdenv.hostNixSystem == "x86_64-linux" && backendStdenv.cc.libcxx != null)
+        {
+          libcxxOnX86 = {
+            kind = "broken";
+            message = "cannot use libc++ on x86_64-linux.";
+          };
+        };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index f7a68876382a..a7feeb196e42 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -56,78 +56,6 @@ buildRedist (
       libcublas # libcublasLt.so.%s
     ];
 
-    # NOTE:
-    #   With cuDNN forward compatibility, all non-natively supported compute capabilities JIT compile PTX kernels.
-    #
-    #   While this is sub-optimal and we should warn the user and encourage them to use a newer version of cuDNN, we
-    #   have no clean mechanism by which we can warn the user, or allow silencing such a warning if the use of an
-    #   older cuDNN is intentional.
-    #
-    #   As such, we only warn about capabilities which are no longer supported by cuDNN.
-    #
-    # NOTE:
-    #
-    #   NVIDIA promises forward compatibility of cuDNN for major versions of CUDA. As an example, the cuDNN build for
-    #   CUDA 12 is compatible with all, and will remain compatible with, all CUDA 12 releases. However, this does not
-    #   extend to static linking with CUDA 11!
-    #
-    #   We don't need to check the CUDA version to see if it falls within some supported range -- if a user decides
-    #   to do static linking against some odd combination of CUDA 11 and cuDNN, that's on them.
-    #
-    #   From 9.23.0, the forward compatibility promise covers only the dynamic build: the static build supports linking
-    #   only against the CUDA release it was built with (12.9 and 13.4.1 for 9.27.0).
-    #
-    # NOTE:
-    #
-    #   From 9.26.0, the build for CUDA 13 requires Linux driver 615.71.09 or newer (9.25.1 and earlier required
-    #   580.65.06 or newer, matching the CUDA 13 minor version compatibility requirement; the 9.25.0 preview release
-    #   required 615 or newer). The driver is not known at evaluation time, so we cannot assert on it.
-    #
-    # NOTE:
-    #
-    #   From 9.24.0, the causal Conv1d engines are compiled at runtime with NVRTC and locate the CUDA headers they need
-    #   through the CUDA_HOME, CUDA_PATH, or CUDA_ROOT environment variables, which must point to a CUDA Toolkit
-    #   installation (e.g., cudaPackages.cudatoolkit).
-    #
-    #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/support-matrix.html
-    #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html
-    #
-    platformAssertions =
-      let
-        # Create variables and use logical OR to allow short-circuiting.
-
-        cudnnAtLeast912 = cudnnAtLeast "9.12";
-        cudnnAtLeast88 = cudnnAtLeast912 || cudnnAtLeast "8.8";
-        cudnnAtLeast85 = cudnnAtLeast88 || cudnnAtLeast "8.5";
-
-        allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
-        allCCNewerThan50 = allCCNewerThan75 || lib.all (lib.flip lib.versionAtLeast "5.0") cudaCapabilities;
-        allCCNewerThan35 = allCCNewerThan50 || lib.all (lib.flip lib.versionAtLeast "3.5") cudaCapabilities;
-      in
-      [
-        # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-850/support-matrix/index.html#cudnn-cuda-hardware-versions
-        {
-          message =
-            "cuDNN releases since 8.5 (found ${finalAttrs.version})"
-            + " support CUDA compute capabilities 3.5 and newer (found ${builtins.toJSON cudaCapabilities})";
-          assertion = cudnnAtLeast85 -> allCCNewerThan35;
-        }
-        # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html#cudnn-cuda-hardware-versions
-        {
-          message =
-            "cuDNN releases since 8.8 (found ${finalAttrs.version})"
-            + " support CUDA compute capabilities 5.0 and newer (found ${builtins.toJSON cudaCapabilities})";
-          assertion = cudnnAtLeast88 -> allCCNewerThan50;
-        }
-        # https://docs.nvidia.com/deeplearning/cudnn/backend/v9.12.0/reference/support-matrix.html#gpu-cuda-toolkit-and-cuda-driver-requirements
-        {
-          message =
-            "cuDNN releases since 9.12 (found ${finalAttrs.version})"
-            + " support CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities})";
-          assertion = cudnnAtLeast912 -> allCCNewerThan75;
-        }
-      ];
-
     meta = {
       description = "GPU-accelerated library of primitives for deep neural networks";
       longDescription = ''
@@ -139,6 +67,82 @@ buildRedist (
 
       license = lib.licenses.nvidiaCudnn;
 
+      # NOTE:
+      #   With cuDNN forward compatibility, all non-natively supported compute capabilities JIT compile PTX kernels.
+      #
+      #   While this is sub-optimal and we should warn the user and encourage them to use a newer version of cuDNN, we
+      #   have no clean mechanism by which we can warn the user, or allow silencing such a warning if the use of an
+      #   older cuDNN is intentional.
+      #
+      #   As such, we only warn about capabilities which are no longer supported by cuDNN.
+      #
+      # NOTE:
+      #
+      #   NVIDIA promises forward compatibility of cuDNN for major versions of CUDA. As an example, the cuDNN build for
+      #   CUDA 12 is compatible with all, and will remain compatible with, all CUDA 12 releases. However, this does not
+      #   extend to static linking with CUDA 11!
+      #
+      #   We don't need to check the CUDA version to see if it falls within some supported range -- if a user decides
+      #   to do static linking against some odd combination of CUDA 11 and cuDNN, that's on them.
+      #
+      #   From 9.23.0, the forward compatibility promise covers only the dynamic build: the static build supports linking
+      #   only against the CUDA release it was built with (12.9 and 13.4.1 for 9.27.0).
+      #
+      # NOTE:
+      #
+      #   From 9.26.0, the build for CUDA 13 requires Linux driver 615.71.09 or newer (9.25.1 and earlier required
+      #   580.65.06 or newer, matching the CUDA 13 minor version compatibility requirement; the 9.25.0 preview release
+      #   required 615 or newer). The driver is not known at evaluation time, so we cannot assert on it.
+      #
+      # NOTE:
+      #
+      #   From 9.24.0, the causal Conv1d engines are compiled at runtime with NVRTC and locate the CUDA headers they need
+      #   through the CUDA_HOME, CUDA_PATH, or CUDA_ROOT environment variables, which must point to a CUDA Toolkit
+      #   installation (e.g., cudaPackages.cudatoolkit).
+      #
+      #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/support-matrix.html
+      #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html
+      #
+      problems =
+        let
+          # Create variables and use logical OR to allow short-circuiting.
+
+          cudnnAtLeast912 = cudnnAtLeast "9.12";
+          cudnnAtLeast88 = cudnnAtLeast912 || cudnnAtLeast "8.8";
+          cudnnAtLeast85 = cudnnAtLeast88 || cudnnAtLeast "8.5";
+
+          allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
+          allCCNewerThan50 = allCCNewerThan75 || lib.all (lib.flip lib.versionAtLeast "5.0") cudaCapabilities;
+          allCCNewerThan35 = allCCNewerThan50 || lib.all (lib.flip lib.versionAtLeast "3.5") cudaCapabilities;
+        in
+        # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-850/support-matrix/index.html#cudnn-cuda-hardware-versions
+        lib.optionalAttrs (cudnnAtLeast85 && !allCCNewerThan35) {
+          cudnn85CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "cuDNN releases since 8.5 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 3.5 and newer (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        }
+        # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html#cudnn-cuda-hardware-versions
+        // lib.optionalAttrs (cudnnAtLeast88 && !allCCNewerThan50) {
+          cudnn88CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "cuDNN releases since 8.8 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 5.0 and newer (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        }
+        # https://docs.nvidia.com/deeplearning/cudnn/backend/v9.12.0/reference/support-matrix.html#gpu-cuda-toolkit-and-cuda-driver-requirements
+        // lib.optionalAttrs (cudnnAtLeast912 && !allCCNewerThan75) {
+          cudnn912CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "cuDNN releases since 9.12 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        };
+
       maintainers = with lib.maintainers; [
         mdaiter
         samuela
diff --git a/pkgs/development/cuda-modules/packages/cudnn_jit.nix b/pkgs/development/cuda-modules/packages/cudnn_jit.nix
index eaf582a7d25d..11de603701ac 100644
--- a/pkgs/development/cuda-modules/packages/cudnn_jit.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn_jit.nix
@@ -32,15 +32,6 @@ buildRedist (finalAttrs: {
     "${lib.getLib cuda_nvrtc}/lib" # libnvrtc.so.%d
   ];
 
-  platformAssertions = [
-    {
-      message =
-        "cuDNN JIT (found ${finalAttrs.version})"
-        + " supports CUDA compute capabilities 8.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "8.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   # Runs the cuDNN frontend samples JIT supports, excluding those relying on precompiled engines.
   passthru.gpuCheck =
     runCommand "${finalAttrs.finalPackage.name}-gpu-check"
@@ -55,7 +46,7 @@ buildRedist (finalAttrs: {
         ];
         requiredSystemFeatures = [ "cuda" ];
         meta = {
-          inherit (finalAttrs.finalPackage.meta) badPlatforms platforms teams;
+          inherit (finalAttrs.finalPackage.meta) platforms problems teams;
         };
       }
       ''
@@ -76,5 +67,15 @@ buildRedist (finalAttrs: {
     homepage = "https://docs.nvidia.com/deeplearning/cudnn/latest/developer/graph-api.html#cudnn-jit";
     changelog = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html";
     license = lib.licenses.nvidiaCudnn;
+    problems =
+      lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "8.0") backendStdenv.cudaCapabilities)
+        {
+          capabilityBelow80 = {
+            kind = "unsupported";
+            message =
+              "cuDNN JIT (found ${finalAttrs.version})"
+              + " requires CUDA compute capabilities 8.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 960a7d59b6e0..724e4aeff8f0 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -51,23 +51,6 @@ buildRedist (
       "libnvidia-ml.so.1"
     ];
 
-    # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
-    platformAssertions = [
-      {
-        message = "cuQuantum supports CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities})";
-        assertion = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
-      }
-    ];
-
-    brokenAssertions = [
-      {
-        message =
-          "cuQuantum releases since 26.09.0 (found ${finalAttrs.version})"
-          + " require cuTENSOR 2.8.0 or newer (found ${libcutensor.version})";
-        assertion = cuquantumAtLeast "26.09" -> lib.versionAtLeast libcutensor.version "2.8";
-      }
-    ];
-
     meta = {
       description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
       longDescription = ''
@@ -76,6 +59,23 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/cuquantum-sdk";
       changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
+
+      # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
+      problems =
+        lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities) {
+          capabilityBelow75 = {
+            kind = "unsupported";
+            message = "cuQuantum requires CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        }
+        // lib.optionalAttrs (cuquantumAtLeast "26.09" && !(lib.versionAtLeast libcutensor.version "2.8")) {
+          cutensorTooOld = {
+            kind = "broken";
+            message =
+              "cuQuantum releases since 26.09.0 (found ${finalAttrs.version})"
+              + " require cuTENSOR 2.8.0 or newer (found ${libcutensor.version}).";
+          };
+        };
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index a1be909232d3..07d8ba8de049 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   addDriverRunpath,
   backendStdenv,
   cmake,
@@ -24,10 +23,9 @@
   gitUpdater,
 }:
 let
-  inherit (_cuda.lib) _mkMetaBadPlatforms;
   inherit (lib) licenses maintainers teams;
   inherit (lib.asserts) assertMsg;
-  inherit (lib.attrsets) getBin;
+  inherit (lib.attrsets) getBin optionalAttrs;
   inherit (lib.lists) all optionals;
   inherit (lib.strings)
     cmakeBool
@@ -206,15 +204,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     };
     # TODO:
     # tests.test = cutlass.overrideAttrs { doCheck = true; };
-
-    # Include required architectures in compatibility check.
-    # https://github.com/NVIDIA/cutlass/tree/main?tab=readme-ov-file#compatibility
-    platformAssertions = [
-      {
-        message = "all capabilities are >= 7.0 (${builtins.toJSON flags.cudaCapabilities})";
-        assertion = all (flip versionAtLeast "7.0") flags.cudaCapabilities;
-      }
-    ];
   };
 
   meta = {
@@ -225,7 +214,14 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    badPlatforms = _mkMetaBadPlatforms finalAttrs;
+    # Include required architectures in compatibility check.
+    # https://github.com/NVIDIA/cutlass/tree/main?tab=readme-ov-file#compatibility
+    problems = optionalAttrs (!(all (flip versionAtLeast "7.0") flags.cudaCapabilities)) {
+      capabilityBelow70 = {
+        kind = "unsupported";
+        message = "cutlass requires CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON flags.cudaCapabilities}).";
+      };
+    };
     maintainers = [ maintainers.connorbaker ];
     teams = [ teams.cuda ];
   };
diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
index c6f2e86b06da..3a80e9dd3e5a 100644
--- a/pkgs/development/cuda-modules/packages/gdrcopy.nix
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   backendStdenv,
   cuda_cudart,
   cuda_nvcc,
@@ -13,7 +12,6 @@
   gitUpdater,
 }:
 let
-  inherit (_cuda.lib) _mkMetaBadPlatforms;
   inherit (lib) licenses maintainers teams;
 in
 backendStdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index fb171c29d039..f8d1f95f0711 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -35,35 +35,6 @@ buildRedist (
       "libcuda.so.1"
     ];
 
-    # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html#hardware-and-software-requirements
-    platformAssertions =
-      let
-        minCudaCapability = if cudaAtLeast "13.0" then "7.5" else "7.0";
-      in
-      [
-        {
-          message =
-            "cuBLASMp for CUDA ${cudaMajorVersion} supports CUDA compute capabilities ${minCudaCapability} and newer"
-            + " (found ${builtins.toJSON cudaCapabilities})";
-          assertion = lib.all (lib.flip lib.versionAtLeast minCudaCapability) cudaCapabilities;
-        }
-        {
-          message = "cuBLASMp requires NCCL, which is unavailable for this platform";
-          assertion = nccl.meta.available;
-        }
-      ];
-
-    # NOTE: The requirement was raised to NCCL 2.29.2 when cuBLASMp 0.8.0 replaced NVSHMEM with NCCL symmetric memory:
-    # https://web.archive.org/web/20260215220513/https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
-    brokenAssertions = [
-      {
-        message =
-          "cuBLASMp releases since 0.8.0 (found ${finalAttrs.version})"
-          + " require NCCL 2.29.2 or newer (found ${nccl.version})";
-        assertion = cublasmpAtLeast "0.8" -> lib.versionAtLeast nccl.version "2.29.2";
-      }
-    ];
-
     meta = {
       description = "High-performance, multi-process, GPU-accelerated library for distributed basic dense linear algebra";
       longDescription = ''
@@ -75,6 +46,36 @@ buildRedist (
       homepage = "https://docs.nvidia.com/cuda/cublasmp";
       changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
       license = lib.licenses.nvidiaMath_sdk_sla;
+
+      # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html#hardware-and-software-requirements
+      problems =
+        let
+          minCudaCapability = if cudaAtLeast "13.0" then "7.5" else "7.0";
+        in
+        lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast minCudaCapability) cudaCapabilities) {
+          capabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "cuBLASMp for CUDA ${cudaMajorVersion} requires CUDA compute capabilities ${minCudaCapability} and newer"
+              + " (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        }
+        // lib.optionalAttrs (!nccl.meta.available) {
+          ncclUnavailable = {
+            kind = "unsupported";
+            message = "cuBLASMp requires NCCL, which is unavailable for this platform.";
+          };
+        }
+        # NOTE: The requirement was raised to NCCL 2.29.2 when cuBLASMp 0.8.0 replaced NVSHMEM with NCCL symmetric memory:
+        # https://web.archive.org/web/20260215220513/https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
+        // lib.optionalAttrs (cublasmpAtLeast "0.8" && !(lib.versionAtLeast nccl.version "2.29.2")) {
+          ncclTooOld = {
+            kind = "broken";
+            message =
+              "cuBLASMp releases since 0.8.0 (found ${finalAttrs.version})"
+              + " require NCCL 2.29.2 or newer (found ${nccl.version}).";
+          };
+        };
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/packages/libcudla.nix b/pkgs/development/cuda-modules/packages/libcudla.nix
index 10c81dfbbb40..e74b70ccab97 100644
--- a/pkgs/development/cuda-modules/packages/libcudla.nix
+++ b/pkgs/development/cuda-modules/packages/libcudla.nix
@@ -24,10 +24,12 @@ buildRedist {
     "libnvdla_runtime.so"
   ];
 
-  platformAssertions = [
-    {
-      message = "Only Xavier (7.2) and Orin (8.7) Jetson devices are supported";
-      assertion = lib.subtractLists [ "7.2" "8.7" ] backendStdenv.cudaCapabilities == [ ];
-    }
-  ];
+  meta.problems =
+    lib.optionalAttrs (lib.subtractLists [ "7.2" "8.7" ] backendStdenv.cudaCapabilities != [ ])
+      {
+        unsupportedJetsonDevice = {
+          kind = "unsupported";
+          message = "Only Xavier (7.2) and Orin (8.7) Jetson devices are supported.";
+        };
+      };
 }
diff --git a/pkgs/development/cuda-modules/packages/libcudss.nix b/pkgs/development/cuda-modules/packages/libcudss.nix
index a74d688caffa..e137e01317e6 100644
--- a/pkgs/development/cuda-modules/packages/libcudss.nix
+++ b/pkgs/development/cuda-modules/packages/libcudss.nix
@@ -36,16 +36,6 @@ buildRedist {
     "libnccl.so.2"
   ];
 
-  # https://docs.nvidia.com/cuda/cudss/index.html
-  platformAssertions = [
-    {
-      message =
-        "cuDSS supports CUDA compute capabilities 6.0 and newer"
-        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   # Update the CMake configurations
   postFixup = ''
     pushd "''${!outputDev:?}/lib/cmake/cudss" >/dev/null
@@ -84,5 +74,16 @@ buildRedist {
     '';
     homepage = "https://developer.nvidia.com/cudss";
     changelog = "https://docs.nvidia.com/cuda/cudss/release_notes.html";
+    # https://docs.nvidia.com/cuda/cudss/index.html
+    problems =
+      lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities)
+        {
+          capabilityBelow60 = {
+            kind = "unsupported";
+            message =
+              "cuDSS requires CUDA compute capabilities 6.0 and newer"
+              + " (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/libcusolvermp.nix b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
index f8c5ead6da90..95f4d025da5a 100644
--- a/pkgs/development/cuda-modules/packages/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
@@ -43,48 +43,6 @@ buildRedist (
       "libcuda.so.1"
     ];
 
-    # https://docs.nvidia.com/cuda/cusolvermp/getting_started/index.html#hardware-and-software-requirements
-    platformAssertions =
-      let
-        minCudaCapability = if cudaAtLeast "13.0" then "7.5" else "7.0";
-      in
-      [
-        {
-          message =
-            "cuSOLVERMp for CUDA ${cudaMajorVersion} supports CUDA compute capabilities ${minCudaCapability} and newer"
-            + " (found ${builtins.toJSON cudaCapabilities})";
-          assertion = lib.all (lib.flip lib.versionAtLeast minCudaCapability) cudaCapabilities;
-        }
-        {
-          message = "cuSOLVERMp requires NCCL, which is unavailable for this platform";
-          assertion = nccl.meta.available;
-        }
-      ];
-
-    # https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html
-    # NOTE: The getting started page requires NCCL 2.29.2 or newer; we apply the requirement from 0.9.0, since that is
-    # when cuSOLVERMp started depending on cuBLASMp 0.9.1 or newer, which requires it (see libcublasmp.nix).
-    brokenAssertions = [
-      {
-        message =
-          "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
-          + " require cuBLASMp 0.9.1 or newer (found ${libcublasmp.version})";
-        assertion = cusolvermpAtLeast "0.9" -> lib.versionAtLeast libcublasmp.version "0.9.1";
-      }
-      {
-        message =
-          "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
-          + " require NCCL 2.29.2 or newer (found ${nccl.version})";
-        assertion = cusolvermpAtLeast "0.9" -> lib.versionAtLeast nccl.version "2.29.2";
-      }
-      {
-        message =
-          "cuSOLVERMp releases before 0.9.0 (found ${finalAttrs.version}) under-report device workspace sizes"
-          + " when used with cuSOLVER from CUDA 13.2 Update 1 and newer (found ${cudaMajorMinorPatchVersion})";
-        assertion = cusolvermpOlder "0.9" -> lib.versionOlder cudaMajorMinorPatchVersion "13.2.1";
-      }
-    ];
-
     meta = {
       description = "High-performance, distributed-memory, GPU-accelerated library that provides tools for solving dense linear systems and eigenvalue problems";
       longDescription = ''
@@ -93,6 +51,57 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/cusolver";
       changelog = "https://docs.nvidia.com/cuda/cusolvermp/release_notes";
+
+      # https://docs.nvidia.com/cuda/cusolvermp/getting_started/index.html#hardware-and-software-requirements
+      problems =
+        let
+          minCudaCapability = if cudaAtLeast "13.0" then "7.5" else "7.0";
+        in
+        lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast minCudaCapability) cudaCapabilities) {
+          capabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "cuSOLVERMp for CUDA ${cudaMajorVersion} requires CUDA compute capabilities ${minCudaCapability} and newer"
+              + " (found ${builtins.toJSON cudaCapabilities}).";
+          };
+        }
+        // lib.optionalAttrs (!nccl.meta.available) {
+          ncclUnavailable = {
+            kind = "unsupported";
+            message = "cuSOLVERMp requires NCCL, which is unavailable for this platform.";
+          };
+        }
+        # https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html
+        # NOTE: The getting started page requires NCCL 2.29.2 or newer; we apply the requirement from 0.9.0, since that is
+        # when cuSOLVERMp started depending on cuBLASMp 0.9.1 or newer, which requires it (see libcublasmp.nix).
+        //
+          lib.optionalAttrs (cusolvermpAtLeast "0.9" && !(lib.versionAtLeast libcublasmp.version "0.9.1"))
+            {
+              cublasmpTooOld = {
+                kind = "broken";
+                message =
+                  "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
+                  + " require cuBLASMp 0.9.1 or newer (found ${libcublasmp.version}).";
+              };
+            }
+        // lib.optionalAttrs (cusolvermpAtLeast "0.9" && !(lib.versionAtLeast nccl.version "2.29.2")) {
+          ncclTooOld = {
+            kind = "broken";
+            message =
+              "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
+              + " require NCCL 2.29.2 or newer (found ${nccl.version}).";
+          };
+        }
+        //
+          lib.optionalAttrs (cusolvermpOlder "0.9" && !(lib.versionOlder cudaMajorMinorPatchVersion "13.2.1"))
+            {
+              cusolverWorkspaceUnderReported = {
+                kind = "broken";
+                message =
+                  "cuSOLVERMp releases before 0.9.0 (found ${finalAttrs.version}) under-report device workspace sizes"
+                  + " when used with cuSOLVER from CUDA 13.2 Update 1 and newer (found ${cudaMajorMinorPatchVersion}).";
+              };
+            };
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
index 6be04a4603d3..00c221b70bbe 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
@@ -30,27 +30,6 @@ buildRedist (finalAttrs: {
   # We do not assert on this, as it would make cuSPARSELt unavailable with the default CUDA capabilities (which include
   # 7.5); consumers built for older capabilities still work, but cannot use cuSPARSELt on those devices.
 
-  # NOTE: From 0.9.0, cuSPARSELt only provides builds for CUDA 13.
-  # https://docs.nvidia.com/cuda/cusparselt/release_notes.html
-  platformAssertions =
-    let
-      cusparseltAtLeast = lib.versionAtLeast finalAttrs.version;
-    in
-    [
-      {
-        message =
-          "cuSPARSELt releases since 0.7.0 (found ${finalAttrs.version})"
-          + " support CUDA 12.8 and newer (found ${cudaMajorMinorVersion})";
-        assertion = cusparseltAtLeast "0.7" -> cudaAtLeast "12.8";
-      }
-      {
-        message =
-          "cuSPARSELt releases since 0.8.0 (found ${finalAttrs.version})"
-          + " support CUDA 12.9 and newer (found ${cudaMajorMinorVersion})";
-        assertion = cusparseltAtLeast "0.8" -> cudaAtLeast "12.9";
-      }
-    ];
-
   meta = {
     description = "High-performance CUDA library dedicated to general matrix-matrix operations in which at least one operand is a structured sparse matrix with 50% sparsity ratio";
     longDescription = ''
@@ -62,5 +41,28 @@ buildRedist (finalAttrs: {
 
     maintainers = [ lib.maintainers.sepiabrown ];
     license = lib.licenses.nvidiaCusparse_lt;
+
+    # NOTE: From 0.9.0, cuSPARSELt only provides builds for CUDA 13.
+    # https://docs.nvidia.com/cuda/cusparselt/release_notes.html
+    problems =
+      let
+        cusparseltAtLeast = lib.versionAtLeast finalAttrs.version;
+      in
+      lib.optionalAttrs (cusparseltAtLeast "0.7" && !(cudaAtLeast "12.8")) {
+        cusparselt07CudaTooOld = {
+          kind = "unsupported";
+          message =
+            "cuSPARSELt releases since 0.7.0 (found ${finalAttrs.version})"
+            + " require CUDA 12.8 and newer (found ${cudaMajorMinorVersion}).";
+        };
+      }
+      // lib.optionalAttrs (cusparseltAtLeast "0.8" && !(cudaAtLeast "12.9")) {
+        cusparselt08CudaTooOld = {
+          kind = "unsupported";
+          message =
+            "cuSPARSELt releases since 0.8.0 (found ${finalAttrs.version})"
+            + " require CUDA 12.9 and newer (found ${cudaMajorMinorVersion}).";
+        };
+      };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index 5c4fe80a9204..06c953469a2e 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -34,23 +34,6 @@ buildRedist (finalAttrs: {
   # NCCL is not available on all platforms (e.g., Jetson Orin); libcutensorMp is unusable without it.
   autoPatchelfIgnoreMissingDeps = lib.optionals (!nccl.meta.available) [ "libnccl.so.2" ];
 
-  # https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html
-  # NOTE: Support for Turing (7.5) is deprecated as of 2.8.0.
-  platformAssertions =
-    let
-      inherit (backendStdenv) cudaCapabilities;
-      cutensorAtLeast23 = lib.versionAtLeast finalAttrs.version "2.3";
-      allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
-    in
-    [
-      {
-        message =
-          "cuTENSOR releases since 2.3.0 (found ${finalAttrs.version})"
-          + " support CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities})";
-        assertion = cutensorAtLeast23 -> allCCNewerThan75;
-      }
-    ];
-
   meta = {
     description = "GPU-accelerated tensor linear algebra library for tensor contraction, reduction, and elementwise operations";
     longDescription = ''
@@ -63,5 +46,22 @@ buildRedist (finalAttrs: {
     changelog = "https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html";
 
     license = lib.licenses.nvidiaCutensor;
+
+    # https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html
+    # NOTE: Support for Turing (7.5) is deprecated as of 2.8.0.
+    problems =
+      let
+        inherit (backendStdenv) cudaCapabilities;
+        cutensorAtLeast23 = lib.versionAtLeast finalAttrs.version "2.3";
+        allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
+      in
+      lib.optionalAttrs (cutensorAtLeast23 && !allCCNewerThan75) {
+        cutensor23CapabilityTooOld = {
+          kind = "unsupported";
+          message =
+            "cuTENSOR releases since 2.3.0 (found ${finalAttrs.version})"
+            + " require CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities}).";
+        };
+      };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/libnpp_plus.nix b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
index b33b552d5a03..373d9ac671de 100644
--- a/pkgs/development/cuda-modules/packages/libnpp_plus.nix
+++ b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
@@ -16,18 +16,6 @@ buildRedist (finalAttrs: {
     "stubs"
   ];
 
-  # https://docs.nvidia.com/cuda/nppplus/releasenotes.html
-  platformAssertions = [
-    {
-      message =
-        "NPP+ releases since 0.10.0 (found ${finalAttrs.version})"
-        + " support CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion =
-        lib.versionAtLeast finalAttrs.version "0.10"
-        -> lib.all (lib.flip lib.versionAtLeast "7.5") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   meta = {
     description = "C++ support for interfacing with the NVIDIA Performance Primitives (NPP) library";
     longDescription = ''
@@ -36,5 +24,20 @@ buildRedist (finalAttrs: {
     '';
     homepage = "https://developer.nvidia.com/npp";
     changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes.html";
+    # https://docs.nvidia.com/cuda/nppplus/releasenotes.html
+    problems =
+      lib.optionalAttrs
+        (
+          lib.versionAtLeast finalAttrs.version "0.10"
+          && !lib.all (lib.flip lib.versionAtLeast "7.5") backendStdenv.cudaCapabilities
+        )
+        {
+          nppPlus010CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "NPP+ releases since 0.10.0 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
index 7f9aaa2b7faa..61692540e253 100644
--- a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
+++ b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
@@ -15,16 +15,6 @@ buildRedist {
     "static"
   ];
 
-  # https://docs.nvidia.com/cuda/nvjpeg2000/index.html
-  platformAssertions = [
-    {
-      message =
-        "nvJPEG2000 supports CUDA compute capabilities 6.0 and newer"
-        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   meta = {
     description = "Accelerates the decoding and encoding of JPEG2000 images on NVIDIA GPUs";
     longDescription = ''
@@ -32,5 +22,16 @@ buildRedist {
     '';
     homepage = "https://docs.nvidia.com/cuda/nvjpeg2000";
     changelog = "https://docs.nvidia.com/cuda/nvjpeg2000/releasenotes.html";
+    # https://docs.nvidia.com/cuda/nvjpeg2000/index.html
+    problems =
+      lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities)
+        {
+          capabilityBelow60 = {
+            kind = "unsupported";
+            message =
+              "nvJPEG2000 requires CUDA compute capabilities 6.0 and newer"
+              + " (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 4457c997990e..11e5938af955 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   autoAddDriverRunpath,
   backendStdenv,
   buildPackages,
@@ -52,6 +51,7 @@ let
     maintainers
     makeLibraryPath
     optional
+    optionalAttrs
     optionalString
     optionals
     teams
@@ -261,21 +261,19 @@ backendStdenv.mkDerivation (finalAttrs: {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
     };
-
-    brokenAssertions = [
-      # CUDA pre-11.7 yields macro/type errors in src/include/internal/host_transport/cudawrap.h.
-      {
-        message = "NVSHMEM does not support CUDA releases earlier than 11.7 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "11.7";
-      }
-    ];
   };
 
   meta = {
     description = "Parallel programming interface for NVIDIA GPUs based on OpenSHMEM";
     homepage = "https://github.com/NVIDIA/nvshmem";
     changelog = "https://github.com/NVIDIA/nvshmem/releases/tag/${finalAttrs.src.tag}";
-    broken = _cuda.lib._mkMetaBroken finalAttrs;
+    # CUDA pre-11.7 yields macro/type errors in src/include/internal/host_transport/cudawrap.h.
+    problems = optionalAttrs (!(cudaAtLeast "11.7")) {
+      cudaTooOldForNvshmem = {
+        kind = "broken";
+        message = "NVSHMEM does not support CUDA releases earlier than 11.7 (found ${cudaMajorMinorVersion}).";
+      };
+    };
     # NOTE: There are many licenses:
     # https://github.com/NVIDIA/nvshmem/blob/7dd48c9fd7aa2134264400802881269b7822bd2f/License.txt
     license = licenses.nvidiaCudaRedist;
diff --git a/pkgs/development/cuda-modules/packages/libnvtiff.nix b/pkgs/development/cuda-modules/packages/libnvtiff.nix
index 689bca1c5187..cffeee951f5c 100644
--- a/pkgs/development/cuda-modules/packages/libnvtiff.nix
+++ b/pkgs/development/cuda-modules/packages/libnvtiff.nix
@@ -15,16 +15,6 @@ buildRedist {
     "static"
   ];
 
-  # https://docs.nvidia.com/cuda/nvtiff/index.html
-  platformAssertions = [
-    {
-      message =
-        "nvTIFF supports CUDA compute capabilities 7.0 and newer"
-        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   meta = {
     description = "Accelerates TIFF encode/decode on NVIDIA GPUs";
     longDescription = ''
@@ -32,5 +22,16 @@ buildRedist {
     '';
     homepage = "https://docs.nvidia.com/cuda/nvtiff";
     changelog = "https://docs.nvidia.com/cuda/nvtiff/releasenotes.html";
+    # https://docs.nvidia.com/cuda/nvtiff/index.html
+    problems =
+      lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities)
+        {
+          capabilityBelow70 = {
+            kind = "unsupported";
+            message =
+              "nvTIFF requires CUDA compute capabilities 7.0 and newer"
+              + " (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/mathdx.nix b/pkgs/development/cuda-modules/packages/mathdx.nix
index 9cdc6af5e075..eb75b9141e0b 100644
--- a/pkgs/development/cuda-modules/packages/mathdx.nix
+++ b/pkgs/development/cuda-modules/packages/mathdx.nix
@@ -156,7 +156,7 @@ buildRedist (finalAttrs: {
     requiredSystemFeatures = [ "cuda" ];
 
     meta = {
-      inherit (finalAttrs.finalPackage.meta) badPlatforms platforms teams;
+      inherit (finalAttrs.finalPackage.meta) platforms problems teams;
     };
   };
 
diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
index 91523468cf58..a1fe39a86da2 100644
--- a/pkgs/development/cuda-modules/packages/nccl-ep.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-ep.nix
@@ -81,6 +81,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/nccl/blob/master/contrib/nccl_ep/README.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ thefossguy ];
-    inherit (nccl.meta) platforms badPlatforms;
+    inherit (nccl.meta) platforms problems;
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index eb4290871530..2fee245cc174 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -3,7 +3,6 @@
 # in the case redistributable packages are not available.
 {
   backendStdenv,
-  _cuda,
   cccl,
   cuda_cudart,
   cuda_nvcc,
@@ -18,9 +17,13 @@
   which,
 }:
 let
-  inherit (_cuda.lib) _mkMetaBroken;
   inherit (lib) licenses maintainers teams;
-  inherit (lib.attrsets) getBin getInclude getLib;
+  inherit (lib.attrsets)
+    getBin
+    getInclude
+    getLib
+    optionalAttrs
+    ;
   inherit (lib.lists) optionals;
 in
 backendStdenv.mkDerivation (finalAttrs: {
@@ -83,13 +86,6 @@ backendStdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    brokenAssertions = [
-      {
-        message = "mpi is non-null when mpiSupport is true";
-        assertion = mpiSupport -> mpi != null;
-      }
-    ];
-
     updateScript = gitUpdater {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
@@ -104,7 +100,12 @@ backendStdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ];
     license = licenses.bsd3;
-    broken = _mkMetaBroken finalAttrs;
+    problems = optionalAttrs (mpiSupport && mpi == null) {
+      missingMpi = {
+        kind = "broken";
+        message = "mpi must be non-null when mpiSupport is true.";
+      };
+    };
     maintainers = with maintainers; [ jmillerpdt ];
     teams = [ teams.cuda ];
   };
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 87576cc890fe..696f31fe3c05 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   autoAddDriverRunpath,
   backendStdenv,
   cccl,
@@ -23,7 +22,6 @@
   withRdmaCore ? true,
 }:
 let
-  inherit (_cuda.lib) _mkMetaBadPlatforms;
   inherit (backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
   inherit (lib)
     all
@@ -36,6 +34,7 @@ let
     maintainers
     makeLibraryPath
     optional
+    optionalAttrs
     optionalString
     teams
     versionAtLeast
@@ -175,14 +174,6 @@ backendStdenv.mkDerivation (finalAttrs: {
   disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
 
   passthru = {
-    platformAssertions = [
-      {
-        message = "Pre-Thor Jetson devices (CUDA capabilities < 10.1) are not supported by NCCL";
-        assertion =
-          !hasJetsonCudaCapability || all (flip versionAtLeast "10.1") requestedJetsonCudaCapabilities;
-      }
-    ];
-
     updateScript = gitUpdater {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
@@ -200,7 +191,15 @@ backendStdenv.mkDerivation (finalAttrs: {
     ];
     # NCCL is not supported on Pre-Thor Jetsons, because it does not use NVLink or PCI-e for inter-GPU communication.
     # https://forums.developer.nvidia.com/t/can-jetson-orin-support-nccl/232845/9
-    badPlatforms = _mkMetaBadPlatforms finalAttrs;
+    problems =
+      optionalAttrs
+        (hasJetsonCudaCapability && !(all (flip versionAtLeast "10.1") requestedJetsonCudaCapabilities))
+        {
+          preThorJetsonUnsupported = {
+            kind = "unsupported";
+            message = "Pre-Thor Jetson devices (CUDA capabilities < 10.1) are not supported by NCCL.";
+          };
+        };
     maintainers = with maintainers; [
       mdaiter
     ];
diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index a698bba65a8b..e17fe1b4510b 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -112,17 +112,6 @@ buildRedist (
       "libnvidia-ml.so.1"
     ];
 
-    brokenAssertions = [
-      {
-        message = "Qt 5 is required and available";
-        assertion = lib.versionOlder finalAttrs.version "2022.2.0" -> qt5 != null;
-      }
-      {
-        message = "Qt 6 is required and available";
-        assertion = lib.versionAtLeast finalAttrs.version "2022.2.0" -> qt6 != null;
-      }
-    ];
-
     meta = {
       description = "Interactive profiler for CUDA and NVIDIA OptiX";
       longDescription = ''
@@ -135,6 +124,20 @@ buildRedist (
       changelog = "https://docs.nvidia.com/nsight-compute/ReleaseNotes";
 
       mainProgram = "ncu";
+
+      problems =
+        lib.optionalAttrs (lib.versionOlder finalAttrs.version "2022.2.0" && qt5 == null) {
+          qt5Missing = {
+            kind = "broken";
+            message = "Qt 5 is required but unavailable.";
+          };
+        }
+        // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "2022.2.0" && qt6 == null) {
+          qt6Missing = {
+            kind = "broken";
+            message = "Qt 6 is required but unavailable.";
+          };
+        };
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 19ec4db12736..086d43805ab7 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -151,22 +151,6 @@ buildRedist (
       "libnvidia-ml.so.1"
     ];
 
-    brokenAssertions = [
-      {
-        # Boost 1.70 has been deprecated in Nixpkgs; releases older than the one for CUDA 11.8 are not supported.
-        message = "Boost 1.70 is required and available";
-        assertion = lib.versionAtLeast finalAttrs.version "2022.4.2.1";
-      }
-      {
-        message = "Qt 5 is required and available";
-        assertion = lib.versionOlder finalAttrs.version "2022.4.2.1" -> qt5 != null;
-      }
-      {
-        message = "Qt 6 is required and available";
-        assertion = lib.versionAtLeast finalAttrs.version "2022.4.2.1" -> qt6 != null;
-      }
-    ];
-
     meta = {
       description = "System-wide performance analysis and visualization tool";
       longDescription = ''
@@ -176,6 +160,27 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/nsight-systems";
       changelog = "https://docs.nvidia.com/nsight-systems/ReleaseNotes";
+
+      problems =
+        # Boost 1.70 has been deprecated in Nixpkgs; releases older than the one for CUDA 11.8 are not supported.
+        lib.optionalAttrs (lib.versionOlder finalAttrs.version "2022.4.2.1") {
+          boost170Missing = {
+            kind = "broken";
+            message = "Boost 1.70 is required but no longer available.";
+          };
+        }
+        // lib.optionalAttrs (lib.versionOlder finalAttrs.version "2022.4.2.1" && qt5 == null) {
+          qt5Missing = {
+            kind = "broken";
+            message = "Qt 5 is required but unavailable.";
+          };
+        }
+        // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "2022.4.2.1" && qt6 == null) {
+          qt6Missing = {
+            kind = "broken";
+            message = "Qt 6 is required but unavailable.";
+          };
+        };
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/packages/nvcomp/package.nix b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
index 7a874146024d..ecaa9278e939 100644
--- a/pkgs/development/cuda-modules/packages/nvcomp/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
@@ -18,16 +18,6 @@ buildRedist (finalAttrs: {
     "static"
   ];
 
-  # https://docs.nvidia.com/cuda/nvcomp/installation.html
-  platformAssertions = [
-    {
-      message =
-        "nvCOMP supports CUDA compute capabilities 7.0 and newer"
-        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
   # Compresses and decompresses a batch with the LZ4 C API on the GPU and checks the result.
   passthru.gpuCheck = backendStdenv.mkDerivation {
     __structuredAttrs = true;
@@ -68,7 +58,7 @@ buildRedist (finalAttrs: {
     requiredSystemFeatures = [ "cuda" ];
 
     meta = {
-      inherit (finalAttrs.finalPackage.meta) badPlatforms platforms teams;
+      inherit (finalAttrs.finalPackage.meta) platforms problems teams;
     };
   };
 
@@ -79,5 +69,16 @@ buildRedist (finalAttrs: {
     '';
     homepage = "https://developer.nvidia.com/nvcomp";
     changelog = "https://docs.nvidia.com/cuda/nvcomp/release_notes.html";
+    # https://docs.nvidia.com/cuda/nvcomp/installation.html
+    problems =
+      lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities)
+        {
+          capabilityBelow70 = {
+            kind = "unsupported";
+            message =
+              "nvCOMP requires CUDA compute capabilities 7.0 and newer"
+              + " (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+          };
+        };
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/raft.nix b/pkgs/development/cuda-modules/packages/raft.nix
index cd4612cdb445..85a8679429a0 100644
--- a/pkgs/development/cuda-modules/packages/raft.nix
+++ b/pkgs/development/cuda-modules/packages/raft.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   addDriverRunpath,
   backendStdenv,
   cmake,
@@ -119,17 +118,6 @@ backendStdenv.mkDerivation (finalAttrs: {
       ];
       doCheck = true;
     };
-    platformAssertions = [
-      {
-        message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "13.4";
-      }
-      # https://docs.rapids.ai/install#system-req
-      {
-        message = "RAFT supports CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-        assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
-      }
-    ];
   };
 
   meta = {
@@ -141,7 +129,20 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    problems =
+      lib.optionalAttrs (!(cudaAtLeast "13.4")) {
+        cudaTooOld = {
+          kind = "unsupported";
+          message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion}).";
+        };
+      }
+      # https://docs.rapids.ai/install#system-req
+      // lib.optionalAttrs (!lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities) {
+        capabilityBelow70 = {
+          kind = "unsupported";
+          message = "RAFT requires CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities}).";
+        };
+      };
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
   };
diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
index e378d4a1f75c..a4d64a7845da 100644
--- a/pkgs/development/cuda-modules/packages/rmm.nix
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   addDriverRunpath,
   backendStdenv,
   cmake,
@@ -100,12 +99,6 @@ backendStdenv.mkDerivation (finalAttrs: {
       ];
       doCheck = true;
     };
-    platformAssertions = [
-      {
-        message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "13.4";
-      }
-    ];
   };
 
   meta = {
@@ -117,7 +110,12 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    problems = lib.optionalAttrs (!(cudaAtLeast "13.4")) {
+      cudaTooOld = {
+        kind = "unsupported";
+        message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion}).";
+      };
+    };
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
   };
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 0ffb50e6aeaa..c1f6e3490559 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -11,6 +11,7 @@
 }:
 let
   inherit (backendStdenv) cudaCapabilities hasJetsonCudaCapability hostRedistSystem;
+  inherit (lib.attrsets) optionalAttrs;
   inherit (lib.lists) optionals;
   inherit (lib.strings) concatStringsSep optionalString;
 in
@@ -184,49 +185,6 @@ buildRedist (
         "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-EnterpriseTargets-*.cmake
     '';
 
-    # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
-    # NOTE: The support matrix lists only CUDA 13.4 Update 1 for the linux-sbsa release of 11.4.0 (built with CUDA 13.4
-    # Update 1), while stating that its packages require CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
-    # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
-    # supports Jetson Orin (8.7) and Thor (11.0).
-    # NOTE: The support matrix lists CUDA 13.3 for the linux-sbsa release of 11.1.0 (built with CUDA 13.3) and CUDA 13.2
-    # for its JetPack release, which uses the same archive and supports Jetson Orin (8.7) and Thor (11.0).
-    # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/support-matrix.html
-    platformAssertions = [
-      {
-        message =
-          "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
-          + " support CUDA compute capabilities 7.0 and newer (found ${cudaCapabilitiesJSON})";
-        assertion = tensorrtAtLeast100 -> allCCNewerThan70;
-      }
-      {
-        message =
-          "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
-          + " support only CUDA compute capability 8.7 (Jetson Orin) for pre-Thor Jetson devices"
-          + " (found ${cudaCapabilitiesJSON})";
-        assertion =
-          tensorrtAtLeast100 && hostRedistSystem == "linux-aarch64" -> cudaCapabilities == [ "8.7" ];
-      }
-      {
-        message =
-          "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
-          + " support CUDA 12.4 and newer for pre-Thor Jetson devices (found ${cudaMajorMinorVersion})";
-        assertion = tensorrtAtLeast100 && hostRedistSystem == "linux-aarch64" -> cudaAtLeast "12.4";
-      }
-      {
-        message =
-          "tensorrt releases since 10.5.0 (found ${finalAttrs.version})"
-          + " support CUDA compute capabilities 7.5 and newer (found ${cudaCapabilitiesJSON})";
-        assertion = tensorrtAtLeast105 -> allCCNewerThan75;
-      }
-      {
-        message =
-          "tensorrt releases since 11.2.1 (found ${finalAttrs.version})"
-          + " do not support Jetson devices (found ${cudaCapabilitiesJSON})";
-        assertion = tensorrtAtLeast "11.2.1" -> !hasJetsonCudaCapability;
-      }
-    ];
-
     meta = {
       description = "SDK that facilitates high-performance machine learning inference";
       longDescription = ''
@@ -241,6 +199,62 @@ buildRedist (
       changelog = "https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes.html#release-notes";
       license = lib.licenses.nvidiaTensorrt;
 
+      # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
+      # NOTE: The support matrix lists only CUDA 13.4 Update 1 for the linux-sbsa release of 11.4.0 (built with CUDA 13.4
+      # Update 1), while stating that its packages require CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
+      # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
+      # supports Jetson Orin (8.7) and Thor (11.0).
+      # NOTE: The support matrix lists CUDA 13.3 for the linux-sbsa release of 11.1.0 (built with CUDA 13.3) and CUDA 13.2
+      # for its JetPack release, which uses the same archive and supports Jetson Orin (8.7) and Thor (11.0).
+      # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/support-matrix.html
+      problems =
+        optionalAttrs (tensorrtAtLeast100 && !allCCNewerThan70) {
+          tensorrt100CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 7.0 and newer (found ${cudaCapabilitiesJSON}).";
+          };
+        }
+        //
+          optionalAttrs
+            (tensorrtAtLeast100 && hostRedistSystem == "linux-aarch64" && cudaCapabilities != [ "8.7" ])
+            {
+              tensorrt100JetsonUnsupportedCapability = {
+                kind = "unsupported";
+                message =
+                  "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
+                  + " require CUDA compute capability 8.7 (Jetson Orin) on pre-Thor Jetson devices"
+                  + " (found ${cudaCapabilitiesJSON}).";
+              };
+            }
+        //
+          optionalAttrs (tensorrtAtLeast100 && hostRedistSystem == "linux-aarch64" && !(cudaAtLeast "12.4"))
+            {
+              tensorrt100JetsonCudaTooOld = {
+                kind = "unsupported";
+                message =
+                  "tensorrt releases since 10.0.0 (found ${finalAttrs.version})"
+                  + " require CUDA 12.4 and newer on pre-Thor Jetson devices (found ${cudaMajorMinorVersion}).";
+              };
+            }
+        // optionalAttrs (tensorrtAtLeast105 && !allCCNewerThan75) {
+          tensorrt105CapabilityTooOld = {
+            kind = "unsupported";
+            message =
+              "tensorrt releases since 10.5.0 (found ${finalAttrs.version})"
+              + " require CUDA compute capabilities 7.5 and newer (found ${cudaCapabilitiesJSON}).";
+          };
+        }
+        // optionalAttrs (tensorrtAtLeast "11.2.1" && hasJetsonCudaCapability) {
+          tensorrt1121JetsonUnsupported = {
+            kind = "unsupported";
+            message =
+              "tensorrt releases since 11.2.1 (found ${finalAttrs.version})"
+              + " do not support Jetson devices (found ${cudaCapabilitiesJSON}).";
+          };
+        };
+
       knownVulnerabilities =
         # https://github.com/NixOS/nixpkgs/issues/522570
         # https://nvidia.custhelp.com/app/answers/detail/a_id/5836
diff --git a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
index 6a0ee88ae883..caf031af947a 100644
--- a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
+++ b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   backendStdenv,
   cudaNamePrefix,
   lib,
@@ -34,22 +33,22 @@ let
   );
 in
 linkedWithoutLicenses.overrideAttrs (
-  finalAttrs: prevAttrs: {
+  _finalAttrs: prevAttrs: {
     passthru = prevAttrs.passthru or { } // {
       inherit availableRedistsForPlatform;
-
-      brokenAssertions = prevAttrs.passthru.brokenAssertions or [ ] ++ [
-        {
-          message =
-            "No redists are available for the current NVIDIA system identifier (${backendStdenv.hostRedistSystem});"
-            + " ensure proper licenses are allowed and that the CUDA version in use supports the system";
-          assertion = availableRedistsForPlatform != { };
-        }
-      ];
     };
 
     meta = prevAttrs.meta or { } // {
-      broken = _cuda.lib._mkMetaBroken finalAttrs;
+      problems =
+        prevAttrs.meta.problems or { }
+        // lib.optionalAttrs (availableRedistsForPlatform == { }) {
+          noRedistsAvailable = {
+            kind = "unsupported";
+            message =
+              "No redists are available for the current NVIDIA system identifier (${backendStdenv.hostRedistSystem});"
+              + " ensure proper licenses are allowed and that the CUDA version in use supports the system.";
+          };
+        };
       license = lib.unique (
         lib.concatMap (drv: lib.toList (drv.meta.license or [ ])) (
           lib.attrValues availableRedistsForPlatform
diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index d45b60eecc6e..8d37fab00b39 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -118,6 +118,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
       GaetanLepage
       thefossguy
     ];
-    inherit (cudaPackages.nccl.meta) platforms badPlatforms;
+    inherit (cudaPackages.nccl.meta) platforms problems;
   };
 })
diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index ee333ade6c39..3f88fae6a03b 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -55,8 +55,6 @@ buildPythonPackage {
 
     # Explicitly inherit from TensorRT's meta to avoid pulling in attributes added by stdenv.mkDerivation.
     inherit (meta)
-      badPlatforms
-      broken
       changelog
       downloadPage
       homepage
@@ -64,6 +62,7 @@ buildPythonPackage {
       longDescription
       maintainers
       platforms
+      problems
       sourceProvenance
       teams
       ;
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 8e8561b85a57..1ba805ba92d8 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -53,17 +53,33 @@ let
   );
 
   inherit (release-lib)
+    getPlatforms
     linux
     mapTestOn
-    packagePlatforms
     pkgs
+    recursiveMapPackages
     ;
 
+  # Like `release-lib.getPlatforms`, but also excludes the system `pkgs` is evaluated for when the derivation has an
+  # `unsupported` problem: `release-lib` evaluates `pkgs` with `allowUnsupportedSystem`, which silences such problems.
+  getPlatforms' =
+    drv:
+    let
+      hasUnsupportedProblem = lib.any (problem: problem.kind or null == "unsupported") (
+        lib.attrValues (drv.meta.problems or { })
+      );
+    in
+    lib.subtractLists (lib.optionals hasUnsupportedProblem [ pkgs.stdenv.hostPlatform.system ]) (
+      getPlatforms drv
+    );
+
   # Package sets to evaluate whole
   # Derivations from these package sets are selected based on the value
-  # of their meta.{hydraPlatforms,platforms,badPlatforms} attributes
+  # of their meta.{hydraPlatforms,platforms,badPlatforms,problems} attributes
   autoPackageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
-  autoPackagePlatforms = lib.genAttrs autoPackageSets (pset: packagePlatforms pkgs.${pset});
+  autoPackagePlatforms = lib.genAttrs autoPackageSets (
+    pset: recursiveMapPackages getPlatforms' pkgs.${pset}
+  );
 
   # Explicitly select additional packages to also evaluate
   # The desired platforms must be set explicitly here
