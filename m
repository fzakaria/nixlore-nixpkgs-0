From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.cccl: build from source
Date: Thu, 12 Nov 2026 23:22:34 +0000
Message-ID: <587421.patch.1cacb3efe57e@nixpkgs.nixlore.dev>
In-Reply-To: <587421@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421/commits/1cacb3efe57e5f94f11b1ec15597c89cd82019f5
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CCCL is open source at https://github.com/NVIDIA/cccl and has tagged releases. Building from those tags replaces the CUDA EULA with the CCCL licenses.

releases.nix maps each redistributable's version to its tag and includes ways for patches to be pulled in for builds to pass.

Assisted-By: Claude Opus 5.5
---
 .../cuda-modules/packages/cccl/package.nix    | 138 ++++++++++--------
 .../cuda-modules/packages/cccl/releases.nix   |  71 +++++++++
 2 files changed, 147 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/cccl/releases.nix

diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
index 292920bf0762..7ea73f06c289 100644
--- a/pkgs/development/cuda-modules/packages/cccl/package.nix
+++ b/pkgs/development/cuda-modules/packages/cccl/package.nix
@@ -1,71 +1,65 @@
 {
-  buildRedist,
-  cudaAtLeast,
-  cudaOlder,
-  lib,
+  backendStdenv,
+  callPackage,
+  cmake,
+  fetchFromGitHub,
   fetchpatch,
+  lib,
+  manifests,
+  markForCudatoolkitRootHook,
 }:
-buildRedist {
-  redistName = "cuda";
-  pname = if cudaAtLeast "13.3" then "cccl" else "cuda_cccl";
+let
+  inherit (lib.strings) cmakeBool cmakeFeature;
 
-  # Restrict header-only packages to a single output.
-  # Also, when using multiple outputs (i.e., `out`, `dev`, and `include`), something isn't being patched correctly,
-  # so libnvshmem fails to build, complaining about being unable to find the thrust include directory. This is likely
-  # because the `dev` output contains the CMake configuration and is written to assume it will share a parent
-  # directory with the include directory rather than be in a separate output.
-  outputs = [ "out" ];
+  # NVIDIA renamed cuda_cccl to cccl in CUDA 13.3.
+  redist = manifests.cuda.cccl or manifests.cuda.cuda_cccl;
 
-  prePatch = lib.optionalString (cudaAtLeast "13.0") ''
-    nixLog "removing top-level $PWD/include/nv directory"
-    rm -rfv "$PWD/include/nv"
-    nixLog "un-nesting top-level $PWD/include/cccl directory"
-    mv -v "$PWD/include/cccl"/* "$PWD/include/"
-    nixLog "removing empty $PWD/include/cccl directory"
-    rmdir -v "$PWD/include/cccl"
-  '';
+  release =
+    (import ./releases.nix { inherit fetchpatch; }).${redist.version}
+      or (throw "cudaPackages.cccl: no CCCL release is known for the ${redist.version} redistributable; add it to releases.nix");
+in
+backendStdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
 
-  patches =
-    lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
-      # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
-      # https://github.com/NVIDIA/cccl/issues/4967
-      # https://github.com/NVIDIA/cccl/pull/4972
-      (fetchpatch {
-        name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
-        url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
-        stripLen = 1;
-        hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
-      })
-    ]
-    ++ lib.optionals (cudaAtLeast "13.2" && cudaOlder "13.3") [
-      # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
-      # Backport: https://github.com/NVIDIA/cccl/pull/8771
-      (fetchpatch {
-        name = "fix-invalid-cpp-syntax";
-        url = "https://github.com/NVIDIA/cccl/commit/8e41eeabe54ab9ae48ad5640cfa7153b0a1071af.patch";
-        stripLen = 2;
-        extraPrefix = "include/";
-        hash = "sha256-eko1GSD2NPSLtbQ3diwgKMbuS6wU9lHDOajLJy5lBwM=";
-      })
-    ]
-    ++ lib.optionals (cudaAtLeast "13.4" && cudaOlder "13.5") [
-      # cuda::make_tma_descriptor checks the outermost box dimension instead of the innermost against the 16-byte
-      # requirement, rejecting valid descriptors; fixed in CCCL 3.5.0.
-      # Backport: https://github.com/NVIDIA/cccl/pull/10546
-      (fetchpatch {
-        name = "fix-make_tma_descriptor";
-        url = "https://github.com/NVIDIA/cccl/commit/c95095c8d5faf1d8e978057a4f5cc0c27bccab70.patch";
-        relative = "libcudacxx/include";
-        extraPrefix = "include/";
-        hash = "sha256-QmbzcRMHNX2PuUihaXNrbB2kWwAOUArC4OZ6v9+Tf/g=";
-      })
-    ];
+  pname = "cccl";
+  inherit (release) version;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cccl";
+    tag = "v${finalAttrs.version}";
+    inherit (release) hash;
+  };
 
-  # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
+  patches = release.patches or [ ];
+
+  nativeBuildInputs = [
+    cmake
+    markForCudatoolkitRootHook
+  ];
+
+  # The developer builds need a CUDA compiler, and are enabled by default before CCCL 3.0.
+  cmakeFlags = [
+    (cmakeBool "CCCL_ENABLE_LIBCUDACXX" false)
+    (cmakeBool "CCCL_ENABLE_CUB" false)
+    (cmakeBool "CCCL_ENABLE_THRUST" false)
+    (cmakeBool "CCCL_ENABLE_EXAMPLES" false)
+    # The *-header-search.cmake files append CMAKE_INSTALL_INCLUDEDIR to a path relative to their own directory, so the
+    # absolute path set by the CMake setup hook makes find_package fail to locate the headers.
+    (cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ]
+  # Before CCCL 2.8, the install rules of each library are only enabled with its developer build.
+  ++ lib.optionals (lib.versionOlder finalAttrs.version "2.8") [
+    (cmakeBool "libcudacxx_ENABLE_INSTALL_RULES" true)
+    (cmakeBool "CUB_ENABLE_INSTALL_RULES" true)
+    (cmakeBool "THRUST_ENABLE_INSTALL_RULES" true)
+  ];
+
+  # CUDA 13 installs CCCL in include/cccl, where projects such as CUTLASS look for it.
   # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
-  postInstall = lib.optionalString (cudaAtLeast "13.0") ''
-    nixLog "creating alias for ''${!outputInclude:?}/include/cccl"
-    ln -srv "''${!outputInclude:?}/include" "''${!outputInclude:?}/include/cccl"
+  postInstall = lib.optionalString (lib.versionAtLeast finalAttrs.version "3") ''
+    ln -sv . "$out/include/cccl"
   '';
 
   meta = {
@@ -75,6 +69,26 @@ buildRedist {
       efficient code.
     '';
     homepage = "https://github.com/NVIDIA/cccl";
-    changelog = "https://github.com/NVIDIA/cccl/releases";
+    changelog = "https://github.com/NVIDIA/cccl/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      AND [
+        (WITH asl20 llvm-exception)
+        asl20
+        bsd2
+        bsd3
+        boost
+        mit
+        ncsa
+      ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
+    teams = [ lib.teams.cuda ];
   };
-}
+})
diff --git a/pkgs/development/cuda-modules/packages/cccl/releases.nix b/pkgs/development/cuda-modules/packages/cccl/releases.nix
new file mode 100644
index 000000000000..f6bceb4b92a9
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cccl/releases.nix
@@ -0,0 +1,71 @@
+# The CCCL release each cccl redistributable in the CUDA manifests was built from, read from CCCL_VERSION in its
+# headers. CUDA 13.5's redistributable also has cuda::ptx wrappers for PTX ISA 9.5, which are in no public commit, so
+# v3.5.0 lacks them.
+{ fetchpatch }:
+{
+  "12.6.77" = {
+    version = "2.5.0";
+    hash = "sha256-4rIeweyaVIz1Z+2g0pTTZRSkYSNr5PClAPm2G95YJuw=";
+  };
+  "12.8.90" = {
+    version = "2.7.0";
+    hash = "sha256-rgvEVEdHLvvT0CEhRSM1Y6xSO4ca0Ekw9mjW4Es/w3E=";
+  };
+  "12.9.27" = {
+    version = "2.8.2";
+    hash = "sha256-gF0SyS/BOr+ZnFVabFnRdzhim/Xx+ZXjWFWFXsM541s=";
+    patches = [
+      # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
+      # https://github.com/NVIDIA/cccl/issues/4967
+      # https://github.com/NVIDIA/cccl/pull/4972
+      (fetchpatch {
+        name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
+        url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
+        hash = "sha256-bTECDc7P5sBHSffa/fP1Uu/yP/r+M2hbgTNTh0FLmoU=";
+      })
+    ];
+  };
+  "13.0.85" = {
+    version = "3.0.1";
+    hash = "sha256-KZtvyVRXpUtIgN0xmVlDVkVJF1tl6Xd/uGiu3reF5pI=";
+  };
+  "13.1.115" = {
+    version = "3.1.4";
+    hash = "sha256-5uhQAP9jqSq9maUnHsh9SSTMOWERHUKkhf9TvUNVDsE=";
+  };
+  "13.2.86" = {
+    version = "3.2.0";
+    hash = "sha256-tvrJQeK7z65i7l3nb58++QyO3cc8lBu/VIeLvCfRLVo=";
+    patches = [
+      # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
+      # Backport: https://github.com/NVIDIA/cccl/pull/8771
+      (fetchpatch {
+        name = "fix-invalid-cpp-syntax";
+        url = "https://github.com/NVIDIA/cccl/commit/8e41eeabe54ab9ae48ad5640cfa7153b0a1071af.patch";
+        hash = "sha256-OQC/uTlTdqCF5a70cv225/p+sr4chHrNoHzE6wHJ3MA=";
+      })
+    ];
+  };
+  "13.3.3.4.1" = {
+    version = "3.3.4";
+    hash = "sha256-f+GUqCfulOzpytMAcfshD2oWVAw5GEoGSohKXAYEUCc=";
+  };
+  "13.3.4.3.1" = {
+    version = "3.4.3";
+    hash = "sha256-/qoLUeHUAaj+auoA1ScfIAGCX8UsND2Q98Fytrd3t2s=";
+    patches = [
+      # cuda::make_tma_descriptor checks the outermost box dimension instead of the innermost against the 16-byte
+      # requirement, rejecting valid descriptors; fixed in CCCL 3.5.0.
+      # Backport: https://github.com/NVIDIA/cccl/pull/10546
+      (fetchpatch {
+        name = "fix-make_tma_descriptor";
+        url = "https://github.com/NVIDIA/cccl/commit/c95095c8d5faf1d8e978057a4f5cc0c27bccab70.patch";
+        hash = "sha256-3j/mT9hzqGf7dK7v+pQkPxhF92RipncuHhoTatvACE0=";
+      })
+    ];
+  };
+  "13.3.5.0.6" = {
+    version = "3.5.0";
+    hash = "sha256-DqX/KyBZOr1NjBb+fPgM2+OuF6n0oq2eYakCpONuOfo=";
+  };
+}
