From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda-modules: avoid unnecessary re-evaluations
Date: Tue, 18 Nov 2025 02:49:59 +0000
Message-ID: <462761.patch.2b4578f6e26e@nixpkgs.nixlore.dev>
In-Reply-To: <462761@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761/commits/2b4578f6e26ea6b58c454f625a1bb20b79616d5e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/backendStdenv/default.nix    | 271 ++++++++++++++++++
 pkgs/development/cuda-modules/default.nix     |  86 ++++--
 .../cuda-modules/packages/backendStdenv.nix   | 271 ------------------
 3 files changed, 337 insertions(+), 291 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/backendStdenv/default.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/backendStdenv.nix

diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix
new file mode 100644
index 000000000000..c7b0dbd549a5
--- /dev/null
+++ b/pkgs/development/cuda-modules/backendStdenv/default.nix
@@ -0,0 +1,271 @@
+# This is what nvcc uses as a backend,
+# and it has to be an officially supported one (e.g. gcc14 for cuda12).
+#
+# It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
+# when linked with other C++ libraries.
+# E.g. for cudaPackages_12_9 we use gcc14 with gcc's libstdc++
+# Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
+{
+  _cuda,
+  config,
+  cudaMajorMinorVersion,
+  lib,
+  pkgs,
+  stdenv,
+  stdenvAdapters,
+}:
+let
+  inherit (builtins)
+    throw
+    toJSON
+    toString
+    ;
+  inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
+  inherit (_cuda.lib)
+    _cudaCapabilityIsDefault
+    _cudaCapabilityIsSupported
+    _mkFailedAssertionsString
+    getRedistSystem
+    mkVersionedName
+    ;
+  inherit (lib)
+    assertMsg
+    extendDerivation
+    filter
+    findFirst
+    flip
+    intersectLists
+    pipe
+    range
+    reverseList
+    subtractLists
+    toIntBase10
+    versionAtLeast
+    versionOlder
+    ;
+  inherit (lib.versions) major;
+
+  # NOTE: By virtue of processing a sorted list (allSortedCudaCapabilities), our groups will be sorted.
+
+  architectureSpecificCudaCapabilities = filter (
+    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isArchitectureSpecific
+  ) allSortedCudaCapabilities;
+
+  familySpecificCudaCapabilities = filter (
+    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isFamilySpecific
+  ) allSortedCudaCapabilities;
+
+  jetsonCudaCapabilities = filter (
+    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isJetson
+  ) allSortedCudaCapabilities;
+
+  passthruExtra = {
+    nvccHostCCMatchesStdenvCC = backendStdenv.cc == stdenv.cc;
+
+    # TODO(@connorbaker): Does it make sense to expose the `stdenv` we were called with and the `stdenv` selected
+    # prior to using `stdenvAdapters.useLibsFrom`?
+
+    # The Nix system of the host platform.
+    hostNixSystem = stdenv.hostPlatform.system;
+
+    # The Nix system of the host platform for the CUDA redistributable.
+    hostRedistSystem = getRedistSystem {
+      inherit (passthruExtra) cudaCapabilities;
+      inherit cudaMajorMinorVersion;
+      inherit (stdenv.hostPlatform) system;
+    };
+
+    # Sets whether packages should be built with forward compatibility.
+    # TODO(@connorbaker): If the requested CUDA capabilities are not supported by the current CUDA version,
+    # should we throw an evaluation warning and build with forward compatibility?
+    cudaForwardCompat = config.cudaForwardCompat or true;
+
+    # CUDA capabilities which are supported by the current CUDA version.
+    supportedCudaCapabilities = filter (
+      cudaCapability:
+      _cudaCapabilityIsSupported cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
+    ) allSortedCudaCapabilities;
+
+    # Find the default set of capabilities for this CUDA version using the list of supported capabilities.
+    # Includes only baseline capabilities.
+    defaultCudaCapabilities = filter (
+      cudaCapability:
+      _cudaCapabilityIsDefault cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
+    ) passthruExtra.supportedCudaCapabilities;
+
+    # The resolved requested or default CUDA capabilities.
+    cudaCapabilities =
+      if config.cudaCapabilities or [ ] != [ ] then
+        config.cudaCapabilities
+      else
+        passthruExtra.defaultCudaCapabilities;
+
+    # Requested architecture-specific CUDA capabilities.
+    requestedArchitectureSpecificCudaCapabilities = intersectLists architectureSpecificCudaCapabilities passthruExtra.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include architecture-specific CUDA capabilities.
+    hasArchitectureSpecificCudaCapability =
+      passthruExtra.requestedArchitectureSpecificCudaCapabilities != [ ];
+
+    # Requested family-specific CUDA capabilities.
+    requestedFamilySpecificCudaCapabilities = intersectLists familySpecificCudaCapabilities passthruExtra.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include family-specific CUDA capabilities.
+    hasFamilySpecificCudaCapability = passthruExtra.requestedFamilySpecificCudaCapabilities != [ ];
+
+    # Requested Jetson CUDA capabilities.
+    requestedJetsonCudaCapabilities = intersectLists jetsonCudaCapabilities passthruExtra.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include Jetson CUDA capabilities.
+    hasJetsonCudaCapability = passthruExtra.requestedJetsonCudaCapabilities != [ ];
+  };
+
+  assertions =
+    let
+      # Jetson devices (pre-Thor) cannot be targeted by the same binaries which target non-Jetson devices. While
+      # NVIDIA provides both `linux-aarch64` and `linux-sbsa` packages, which both target `aarch64`,
+      # they are built with different settings and cannot be mixed.
+      preThorJetsonCudaCapabilities = filter (flip versionOlder "10.1") passthruExtra.requestedJetsonCudaCapabilities;
+      postThorJetsonCudaCapabilities = filter (flip versionAtLeast "10.1") passthruExtra.requestedJetsonCudaCapabilities;
+
+      # Remove all known capabilities from the user's list to find unrecognized capabilities.
+      unrecognizedCudaCapabilities = subtractLists allSortedCudaCapabilities passthruExtra.cudaCapabilities;
+
+      # Capabilities which are too old for this CUDA version.
+      tooOldCudaCapabilities = filter (
+        cap:
+        let
+          # This can be null!
+          maybeMax = cudaCapabilityToInfo.${cap}.maxCudaMajorMinorVersion;
+        in
+        maybeMax != null && lib.versionOlder maybeMax cudaMajorMinorVersion
+      ) passthruExtra.cudaCapabilities;
+
+      # Capabilities which are too new for this CUDA version.
+      tooNewCudaCapabilities = filter (
+        cap: lib.versionOlder cudaMajorMinorVersion cudaCapabilityToInfo.${cap}.minCudaMajorMinorVersion
+      ) passthruExtra.cudaCapabilities;
+    in
+    [
+      {
+        message = "Requested unrecognized CUDA capabilities: ${toJSON unrecognizedCudaCapabilities}";
+        assertion = unrecognizedCudaCapabilities == [ ];
+      }
+      {
+        message = "Requested CUDA capabilities which are too old for CUDA ${cudaMajorMinorVersion}: ${toJSON tooOldCudaCapabilities}";
+        assertion = tooOldCudaCapabilities == [ ];
+      }
+      {
+        message = "Requested CUDA capabilities which are too new for CUDA ${cudaMajorMinorVersion}: ${toJSON tooNewCudaCapabilities}";
+        assertion = tooNewCudaCapabilities == [ ];
+      }
+      {
+        message =
+          "Requested Jetson CUDA capabilities (${toJSON passthruExtra.requestedJetsonCudaCapabilities}) require "
+          + "hostPlatform (${passthruExtra.hostNixSystem}) to be aarch64-linux";
+        assertion = passthruExtra.hasJetsonCudaCapability -> passthruExtra.hostNixSystem == "aarch64-linux";
+      }
+      {
+        message =
+          "Requested pre-Thor (10.1) Jetson CUDA capabilities (${toJSON preThorJetsonCudaCapabilities}) cannot be "
+          + "specified with other capabilities (${toJSON (subtractLists preThorJetsonCudaCapabilities passthruExtra.cudaCapabilities)})";
+        assertion =
+          # If there are preThorJetsonCudaCapabilities, they must be the only requested capabilities.
+          preThorJetsonCudaCapabilities != [ ]
+          -> preThorJetsonCudaCapabilities == passthruExtra.cudaCapabilities;
+      }
+      {
+        message =
+          "Requested pre-Thor (10.1) Jetson CUDA capabilities (${toJSON preThorJetsonCudaCapabilities}) require "
+          + "computed NVIDIA hostRedistSystem (${passthruExtra.hostRedistSystem}) to be linux-aarch64";
+        assertion =
+          preThorJetsonCudaCapabilities != [ ] -> passthruExtra.hostRedistSystem == "linux-aarch64";
+      }
+      {
+        message =
+          "Requested post-Thor (10.1) Jetson CUDA capabilities (${toJSON postThorJetsonCudaCapabilities}) require "
+          + "computed NVIDIA hostRedistSystem (${passthruExtra.hostRedistSystem}) to be linux-sbsa";
+        assertion = postThorJetsonCudaCapabilities != [ ] -> passthruExtra.hostRedistSystem == "linux-sbsa";
+      }
+    ];
+
+  failedAssertionsString = _mkFailedAssertionsString assertions;
+
+  # TODO(@connorbaker): Seems like `stdenvAdapters.useLibsFrom` breaks clangStdenv's ability to find header files.
+  # To reproduce: use `nix shell .#cudaPackages_12_6.backendClangStdenv.cc` since CUDA 12.6 supports at most Clang
+  # 18, but the current stdenv uses Clang 19, requiring this code path.
+  # With:
+  #
+  # ```cpp
+  # #include <cmath>
+  #
+  # int main() {
+  #     double value = 0.5;
+  #     double result = std::sin(value);
+  #     return 0;
+  # }
+  # ```
+  #
+  # we get:
+  #
+  # ```console
+  # $ clang++ ./main.cpp
+  # ./main.cpp:1:10: fatal error: 'cmath' file not found
+  #     1 | #include <cmath>
+  #       |          ^~~~~~~
+  # 1 error generated.
+  # ```
+  # TODO(@connorbaker): Seems like even using unmodified `clangStdenv` causes issues -- saxpy fails to build CMake
+  # errors during CUDA compiler identification about invalid redefinitions of things like `realpath`.
+  backendStdenv =
+    let
+      hostCCName =
+        if stdenv.cc.isGNU then
+          "gcc"
+        else if stdenv.cc.isClang then
+          "clang"
+        else
+          throw "cudaPackages.backendStdenv: unsupported host compiler: ${stdenv.cc.name}";
+
+      versions = nvccCompatibilities.${cudaMajorMinorVersion}.${hostCCName};
+
+      stdenvIsSupportedVersion =
+        versionAtLeast (major stdenv.cc.version) versions.minMajorVersion
+        && versionAtLeast versions.maxMajorVersion (major stdenv.cc.version);
+
+      maybeGetVersionedCC =
+        if hostCCName == "gcc" then
+          version: pkgs."gcc${version}Stdenv" or null
+        else
+          version: pkgs."llvmPackages_${version}".stdenv or null;
+
+      maybeHostStdenv =
+        pipe (range (toIntBase10 versions.minMajorVersion) (toIntBase10 versions.maxMajorVersion))
+          [
+            # Convert integers to strings.
+            (map toString)
+            # Prefer the highest available version.
+            reverseList
+            # Map to the actual stdenvs or null if unavailable.
+            (map maybeGetVersionedCC)
+            # Get the first available version.
+            (findFirst (x: x != null) null)
+          ];
+    in
+    # If the current stdenv's compiler version is compatible, or we're on an unsupported host system, use stdenv
+    # directly.
+    # If we're on an unsupported host system (like darwin), there's not much else we can do, but we should not break
+    # evaluation on unsupported systems.
+    if stdenvIsSupportedVersion || passthruExtra.hostRedistSystem == "unsupported" then
+      stdenv
+    # Otherwise, try to find a compatible stdenv.
+    else
+      assert assertMsg (maybeHostStdenv != null)
+        "backendStdenv: no supported host compiler found (tried ${hostCCName} ${versions.minMajorVersion} to ${versions.maxMajorVersion})";
+      stdenvAdapters.useLibsFrom stdenv maybeHostStdenv;
+in
+# TODO: Consider testing whether we in fact use the newer libstdc++
+# NOTE: The assertion message we get from `extendDerivation` is not at all helpful. Instead, we use assertMsg.
+assert assertMsg (failedAssertionsString == "")
+  "${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv has failed assertions:${failedAssertionsString}";
+extendDerivation true passthruExtra backendStdenv
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 5190dcecdb4c..4e288ab8058a 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -24,8 +24,6 @@ let
   cudaMajorMinorVersion = majorMinor cudaMajorMinorPatchVersion;
   cudaMajorVersion = major cudaMajorMinorPatchVersion;
 
-  cudaPackagesMajorMinorVersionedName = mkVersionedName "cudaPackages" cudaMajorMinorVersion;
-
   # We must use an instance of Nixpkgs where the CUDA package set we're building is the default; if we do not, members
   # of the versioned, non-default package sets may rely on (transitively) members of the default, unversioned CUDA
   # package set.
@@ -34,18 +32,36 @@ let
     let
       cudaPackagesUnversionedName = "cudaPackages";
       cudaPackagesMajorVersionedName = mkVersionedName cudaPackagesUnversionedName cudaMajorVersion;
+      cudaPackagesMajorMinorVersionedName = mkVersionedName cudaPackagesUnversionedName cudaMajorMinorVersion;
     in
-    pkgs.extend (
-      final: _: {
-        recurseForDerivations = false;
-        # The CUDA package set will be available as cudaPackages_x_y, so we need only update the aliases for the
-        # minor-versioned and unversioned package sets.
-        # cudaPackages_x = cudaPackages_x_y
-        ${cudaPackagesMajorVersionedName} = final.${cudaPackagesMajorMinorVersionedName};
-        # cudaPackages = cudaPackages_x
-        ${cudaPackagesUnversionedName} = final.${cudaPackagesMajorVersionedName};
-      }
-    );
+    if
+      # If the default CUDA package set is the same as the one we're constructing, pass through pkgs unchanged.
+      # This is a handy speedup for cases where we're using the default CUDA package set and don't need to pay for
+      # a re-instantiation of Nixpkgs.
+      pkgs.${cudaPackagesMajorMinorVersionedName}.manifests
+      == pkgs.${cudaPackagesMajorVersionedName}.manifests
+      &&
+        pkgs.${cudaPackagesMajorMinorVersionedName}.manifests
+        == pkgs.${cudaPackagesUnversionedName}.manifests
+    then
+      pkgs
+    else
+      pkgs.extend (
+        final: _: {
+          recurseForDerivations = false;
+          # The CUDA package set will be available as cudaPackages_x_y, so we need only update the aliases for the
+          # minor-versioned and unversioned package sets.
+          # However, if we do not replace the major-minor-versioned CUDA package set with our own, our use of splicing
+          # causes the package set to be re-evaluated for each build/host/target!
+
+          # cudaPackages_x_y = <package set created in this file>
+          ${cudaPackagesMajorMinorVersionedName} = cudaPackages;
+          # cudaPackages_x = cudaPackages_x_y
+          ${cudaPackagesMajorVersionedName} = final.${cudaPackagesMajorMinorVersionedName};
+          # cudaPackages = cudaPackages_x
+          ${cudaPackagesUnversionedName} = final.${cudaPackagesMajorVersionedName};
+        }
+      );
 
   cudaPackagesFixedPoint =
     finalCudaPackages:
@@ -80,6 +96,24 @@ let
       # depend on them recursively as they are used to add top-level attributes.
       inherit manifests;
 
+      # Construct without relying on the fixed-point to allow the use of backendStdenv in creating CUDA package sets.
+      # For example, this allows selecting manifests by predicating on values like
+      # `backendStdenv.hasJetsonCudaCapability`, which would otherwise result in infinite recursion due to the reliance
+      # on `pkgs'`, which in turn depends on the manifests provided to this file (which can depend on `backendStdenv`).
+      backendStdenv = import ./backendStdenv {
+        inherit
+          _cuda
+          config
+          cudaMajorMinorVersion
+          lib
+          pkgs
+          ;
+        inherit (pkgs)
+          stdenv
+          stdenvAdapters
+          ;
+      };
+
       # Create backendStdenv variants for different host compilers, since users may want to build a CUDA project with
       # Clang or GCC specifically.
       # TODO(@connorbaker): Because of the way our setup hooks and patching of NVCC works, the user's choice of
@@ -96,13 +130,15 @@ let
       # Must be constructed without `callPackage` to avoid replacing the `override` attribute with that of
       # `callPackage`'s.
       buildRedist = import ./buildRedist {
-        inherit (pkgs)
+        inherit
           _cuda
+          config
+          lib
+          ;
+        inherit (pkgs)
           autoAddDriverRunpath
           autoPatchelfHook
-          config
           fetchurl
-          lib
           srcOnly
           stdenv
           stdenvNoCC
@@ -145,8 +181,18 @@ let
     ]
     ++ _cuda.extensions
   );
+
+  # Using lib.makeScopeWithSplicing' instead of the templated one from pkgs' allows us to defer calling pkgs.extend.
+  cudaPackages =
+    lib.makeScopeWithSplicing'
+      {
+        splicePackages = pkgs'.splicePackages;
+        newScope = pkgs'.newScope;
+      }
+      {
+        # In pkgs', the default CUDA package set is always the one we've constructed here.
+        otherSplices = pkgs'.generateSplicesForMkScope [ "cudaPackages" ];
+        f = extends composedExtensions cudaPackagesFixedPoint;
+      };
 in
-pkgs'.makeScopeWithSplicing' {
-  otherSplices = pkgs'.generateSplicesForMkScope [ cudaPackagesMajorMinorVersionedName ];
-  f = extends composedExtensions cudaPackagesFixedPoint;
-}
+cudaPackages
diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
deleted file mode 100644
index c7b0dbd549a5..000000000000
--- a/pkgs/development/cuda-modules/packages/backendStdenv.nix
+++ /dev/null
@@ -1,271 +0,0 @@
-# This is what nvcc uses as a backend,
-# and it has to be an officially supported one (e.g. gcc14 for cuda12).
-#
-# It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
-# when linked with other C++ libraries.
-# E.g. for cudaPackages_12_9 we use gcc14 with gcc's libstdc++
-# Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
-{
-  _cuda,
-  config,
-  cudaMajorMinorVersion,
-  lib,
-  pkgs,
-  stdenv,
-  stdenvAdapters,
-}:
-let
-  inherit (builtins)
-    throw
-    toJSON
-    toString
-    ;
-  inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
-  inherit (_cuda.lib)
-    _cudaCapabilityIsDefault
-    _cudaCapabilityIsSupported
-    _mkFailedAssertionsString
-    getRedistSystem
-    mkVersionedName
-    ;
-  inherit (lib)
-    assertMsg
-    extendDerivation
-    filter
-    findFirst
-    flip
-    intersectLists
-    pipe
-    range
-    reverseList
-    subtractLists
-    toIntBase10
-    versionAtLeast
-    versionOlder
-    ;
-  inherit (lib.versions) major;
-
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
-  passthruExtra = {
-    nvccHostCCMatchesStdenvCC = backendStdenv.cc == stdenv.cc;
-
-    # TODO(@connorbaker): Does it make sense to expose the `stdenv` we were called with and the `stdenv` selected
-    # prior to using `stdenvAdapters.useLibsFrom`?
-
-    # The Nix system of the host platform.
-    hostNixSystem = stdenv.hostPlatform.system;
-
-    # The Nix system of the host platform for the CUDA redistributable.
-    hostRedistSystem = getRedistSystem {
-      inherit (passthruExtra) cudaCapabilities;
-      inherit cudaMajorMinorVersion;
-      inherit (stdenv.hostPlatform) system;
-    };
-
-    # Sets whether packages should be built with forward compatibility.
-    # TODO(@connorbaker): If the requested CUDA capabilities are not supported by the current CUDA version,
-    # should we throw an evaluation warning and build with forward compatibility?
-    cudaForwardCompat = config.cudaForwardCompat or true;
-
-    # CUDA capabilities which are supported by the current CUDA version.
-    supportedCudaCapabilities = filter (
-      cudaCapability:
-      _cudaCapabilityIsSupported cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
-    ) allSortedCudaCapabilities;
-
-    # Find the default set of capabilities for this CUDA version using the list of supported capabilities.
-    # Includes only baseline capabilities.
-    defaultCudaCapabilities = filter (
-      cudaCapability:
-      _cudaCapabilityIsDefault cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
-    ) passthruExtra.supportedCudaCapabilities;
-
-    # The resolved requested or default CUDA capabilities.
-    cudaCapabilities =
-      if config.cudaCapabilities or [ ] != [ ] then
-        config.cudaCapabilities
-      else
-        passthruExtra.defaultCudaCapabilities;
-
-    # Requested architecture-specific CUDA capabilities.
-    requestedArchitectureSpecificCudaCapabilities = intersectLists architectureSpecificCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include architecture-specific CUDA capabilities.
-    hasArchitectureSpecificCudaCapability =
-      passthruExtra.requestedArchitectureSpecificCudaCapabilities != [ ];
-
-    # Requested family-specific CUDA capabilities.
-    requestedFamilySpecificCudaCapabilities = intersectLists familySpecificCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include family-specific CUDA capabilities.
-    hasFamilySpecificCudaCapability = passthruExtra.requestedFamilySpecificCudaCapabilities != [ ];
-
-    # Requested Jetson CUDA capabilities.
-    requestedJetsonCudaCapabilities = intersectLists jetsonCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include Jetson CUDA capabilities.
-    hasJetsonCudaCapability = passthruExtra.requestedJetsonCudaCapabilities != [ ];
-  };
-
-  assertions =
-    let
-      # Jetson devices (pre-Thor) cannot be targeted by the same binaries which target non-Jetson devices. While
-      # NVIDIA provides both `linux-aarch64` and `linux-sbsa` packages, which both target `aarch64`,
-      # they are built with different settings and cannot be mixed.
-      preThorJetsonCudaCapabilities = filter (flip versionOlder "10.1") passthruExtra.requestedJetsonCudaCapabilities;
-      postThorJetsonCudaCapabilities = filter (flip versionAtLeast "10.1") passthruExtra.requestedJetsonCudaCapabilities;
-
-      # Remove all known capabilities from the user's list to find unrecognized capabilities.
-      unrecognizedCudaCapabilities = subtractLists allSortedCudaCapabilities passthruExtra.cudaCapabilities;
-
-      # Capabilities which are too old for this CUDA version.
-      tooOldCudaCapabilities = filter (
-        cap:
-        let
-          # This can be null!
-          maybeMax = cudaCapabilityToInfo.${cap}.maxCudaMajorMinorVersion;
-        in
-        maybeMax != null && lib.versionOlder maybeMax cudaMajorMinorVersion
-      ) passthruExtra.cudaCapabilities;
-
-      # Capabilities which are too new for this CUDA version.
-      tooNewCudaCapabilities = filter (
-        cap: lib.versionOlder cudaMajorMinorVersion cudaCapabilityToInfo.${cap}.minCudaMajorMinorVersion
-      ) passthruExtra.cudaCapabilities;
-    in
-    [
-      {
-        message = "Requested unrecognized CUDA capabilities: ${toJSON unrecognizedCudaCapabilities}";
-        assertion = unrecognizedCudaCapabilities == [ ];
-      }
-      {
-        message = "Requested CUDA capabilities which are too old for CUDA ${cudaMajorMinorVersion}: ${toJSON tooOldCudaCapabilities}";
-        assertion = tooOldCudaCapabilities == [ ];
-      }
-      {
-        message = "Requested CUDA capabilities which are too new for CUDA ${cudaMajorMinorVersion}: ${toJSON tooNewCudaCapabilities}";
-        assertion = tooNewCudaCapabilities == [ ];
-      }
-      {
-        message =
-          "Requested Jetson CUDA capabilities (${toJSON passthruExtra.requestedJetsonCudaCapabilities}) require "
-          + "hostPlatform (${passthruExtra.hostNixSystem}) to be aarch64-linux";
-        assertion = passthruExtra.hasJetsonCudaCapability -> passthruExtra.hostNixSystem == "aarch64-linux";
-      }
-      {
-        message =
-          "Requested pre-Thor (10.1) Jetson CUDA capabilities (${toJSON preThorJetsonCudaCapabilities}) cannot be "
-          + "specified with other capabilities (${toJSON (subtractLists preThorJetsonCudaCapabilities passthruExtra.cudaCapabilities)})";
-        assertion =
-          # If there are preThorJetsonCudaCapabilities, they must be the only requested capabilities.
-          preThorJetsonCudaCapabilities != [ ]
-          -> preThorJetsonCudaCapabilities == passthruExtra.cudaCapabilities;
-      }
-      {
-        message =
-          "Requested pre-Thor (10.1) Jetson CUDA capabilities (${toJSON preThorJetsonCudaCapabilities}) require "
-          + "computed NVIDIA hostRedistSystem (${passthruExtra.hostRedistSystem}) to be linux-aarch64";
-        assertion =
-          preThorJetsonCudaCapabilities != [ ] -> passthruExtra.hostRedistSystem == "linux-aarch64";
-      }
-      {
-        message =
-          "Requested post-Thor (10.1) Jetson CUDA capabilities (${toJSON postThorJetsonCudaCapabilities}) require "
-          + "computed NVIDIA hostRedistSystem (${passthruExtra.hostRedistSystem}) to be linux-sbsa";
-        assertion = postThorJetsonCudaCapabilities != [ ] -> passthruExtra.hostRedistSystem == "linux-sbsa";
-      }
-    ];
-
-  failedAssertionsString = _mkFailedAssertionsString assertions;
-
-  # TODO(@connorbaker): Seems like `stdenvAdapters.useLibsFrom` breaks clangStdenv's ability to find header files.
-  # To reproduce: use `nix shell .#cudaPackages_12_6.backendClangStdenv.cc` since CUDA 12.6 supports at most Clang
-  # 18, but the current stdenv uses Clang 19, requiring this code path.
-  # With:
-  #
-  # ```cpp
-  # #include <cmath>
-  #
-  # int main() {
-  #     double value = 0.5;
-  #     double result = std::sin(value);
-  #     return 0;
-  # }
-  # ```
-  #
-  # we get:
-  #
-  # ```console
-  # $ clang++ ./main.cpp
-  # ./main.cpp:1:10: fatal error: 'cmath' file not found
-  #     1 | #include <cmath>
-  #       |          ^~~~~~~
-  # 1 error generated.
-  # ```
-  # TODO(@connorbaker): Seems like even using unmodified `clangStdenv` causes issues -- saxpy fails to build CMake
-  # errors during CUDA compiler identification about invalid redefinitions of things like `realpath`.
-  backendStdenv =
-    let
-      hostCCName =
-        if stdenv.cc.isGNU then
-          "gcc"
-        else if stdenv.cc.isClang then
-          "clang"
-        else
-          throw "cudaPackages.backendStdenv: unsupported host compiler: ${stdenv.cc.name}";
-
-      versions = nvccCompatibilities.${cudaMajorMinorVersion}.${hostCCName};
-
-      stdenvIsSupportedVersion =
-        versionAtLeast (major stdenv.cc.version) versions.minMajorVersion
-        && versionAtLeast versions.maxMajorVersion (major stdenv.cc.version);
-
-      maybeGetVersionedCC =
-        if hostCCName == "gcc" then
-          version: pkgs."gcc${version}Stdenv" or null
-        else
-          version: pkgs."llvmPackages_${version}".stdenv or null;
-
-      maybeHostStdenv =
-        pipe (range (toIntBase10 versions.minMajorVersion) (toIntBase10 versions.maxMajorVersion))
-          [
-            # Convert integers to strings.
-            (map toString)
-            # Prefer the highest available version.
-            reverseList
-            # Map to the actual stdenvs or null if unavailable.
-            (map maybeGetVersionedCC)
-            # Get the first available version.
-            (findFirst (x: x != null) null)
-          ];
-    in
-    # If the current stdenv's compiler version is compatible, or we're on an unsupported host system, use stdenv
-    # directly.
-    # If we're on an unsupported host system (like darwin), there's not much else we can do, but we should not break
-    # evaluation on unsupported systems.
-    if stdenvIsSupportedVersion || passthruExtra.hostRedistSystem == "unsupported" then
-      stdenv
-    # Otherwise, try to find a compatible stdenv.
-    else
-      assert assertMsg (maybeHostStdenv != null)
-        "backendStdenv: no supported host compiler found (tried ${hostCCName} ${versions.minMajorVersion} to ${versions.maxMajorVersion})";
-      stdenvAdapters.useLibsFrom stdenv maybeHostStdenv;
-in
-# TODO: Consider testing whether we in fact use the newer libstdc++
-# NOTE: The assertion message we get from `extendDerivation` is not at all helpful. Instead, we use assertMsg.
-assert assertMsg (failedAssertionsString == "")
-  "${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv has failed assertions:${failedAssertionsString}";
-extendDerivation true passthruExtra backendStdenv
