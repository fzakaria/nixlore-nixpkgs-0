From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/78] rocmPackages_10.migraphx: init at 10.1
Date: Tue, 27 Oct 2026 04:27:07 +0000
Message-ID: <579527.patch.4ce157e3e6fe@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/4ce157e3e6fe5d310864c9767e3a0fd8e13ed4f0
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.migraphx copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.migraphx: 7.2.4 -> 10.1.0, stub
rocm_add_version_resource":

Its rocm-10.1 tag calls rocm_add_version_resource() in
src/CMakeLists.txt, but that rocm-cmake macro is not present in the
therock-10.1 tag the rest of the set builds against (it currently only
lives on rocm-cmake's develop branch), so configure fails with 'Unknown
CMake command "rocm_add_version_resource"'.

Upstream the macro's entire body is guarded by if(WIN32) -- it only
emits a Windows .rc VERSIONINFO resource and is a no-op on Linux.
Provide a guarded no-op stub after find_package(ROCmCMakeBuildTools) so
it stays inert once rocm-cmake ships the macro on a release tag.

This unblocks onnxruntime's MIGraphX execution provider and, through it,
obs-backgroundremoval on ROCm 10.

Revised during the split review:

Take rocmlir-triton, the rocMLIR fork MIGraphX 10.1 pins.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../rocm-modules/10/migraphx/default.nix      | 42 ++++++++++++-------
 2 files changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 213f0452e0c1..6d29b532ea4e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -181,6 +181,8 @@ let
 
       miopen-hip = self.miopen;
 
+      migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
+
       # Even if config.rocmSupport is false we need rocmSupport true
       # version of ucc/ucx in openmpi in this package set
       openmpi = openmpi-orig.override (
diff --git a/pkgs/development/rocm-modules/10/migraphx/default.nix b/pkgs/development/rocm-modules/10/migraphx/default.nix
index dfa8bd5ea457..3008b3bba10d 100644
--- a/pkgs/development/rocm-modules/10/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/10/migraphx/default.nix
@@ -13,7 +13,7 @@
   hipblas-common,
   hipblas,
   hipblaslt,
-  rocmlir,
+  rocmlir-triton,
   miopen,
   protobuf,
   abseil-cpp,
@@ -65,7 +65,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "migraphx";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "AMDMIGraphX";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-oDVJn2vwSoLxrA5ynRduZ3uRR8XhBa0pAf3Vyx7o3HE=";
+    hash = "sha256-NusXF2BrmLrAbImnBh4zGKrsBs2O8E6R0kMmPN5S858=";
   };
 
   nativeBuildInputs = [
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     hipblas-common
     hipblas
     hipblaslt
-    rocmlir
+    rocmlir-triton
     miopen
     protobuf
     half
@@ -149,18 +149,32 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    export CXXFLAGS+=" -w -isystem${rocmlir}/include/rocmlir -I${half}/include -I${lib.getInclude abseil-cpp'}/include -I${hipblas-common}/include -I${lib.getInclude protobuf}/include"
-    patchShebangs tools
+        export CXXFLAGS+=" -w -isystem${rocmlir-triton}/include/rocmlir -I${half}/include -I${lib.getInclude abseil-cpp'}/include -I${hipblas-common}/include -I${lib.getInclude protobuf}/include"
+        patchShebangs tools
 
-    # `error: '__clang_hip_runtime_wrapper.h' file not found [clang-diagnostic-error]`
-    substituteInPlace CMakeLists.txt \
-      --replace "set(MIGRAPHX_TIDY_ERRORS ALL)" ""
+        # `error: '__clang_hip_runtime_wrapper.h' file not found [clang-diagnostic-error]`
+        substituteInPlace CMakeLists.txt \
+          --replace "set(MIGRAPHX_TIDY_ERRORS ALL)" ""
+
+        # AMDMIGraphX's rocm-10.1 tag calls rocm_add_version_resource (src/CMakeLists.txt),
+        # a macro only present in rocm-cmake newer than the therock-10.1 tag the rest of
+        # the set builds against. Upstream it merely emits a Windows .rc VERSIONINFO
+        # resource (its whole body is guarded by `if(WIN32)`), so it is a no-op on Linux.
+        # Provide a guarded stub until rocm-cmake ships it on a release tag.
+        substituteInPlace CMakeLists.txt \
+          --replace-fail \
+            'find_package(ROCmCMakeBuildTools REQUIRED)' \
+            'find_package(ROCmCMakeBuildTools REQUIRED)
+    if(NOT COMMAND rocm_add_version_resource)
+      function(rocm_add_version_resource)
+      endfunction()
+    endif()'
 
-    # Fix Unicode minus sign (U+2212) in comment that breaks EMBED_USE=CArrays
-    # The embed mechanism generates char[] arrays that can't store unicode −
-    # which has values >127
-    substituteInPlace src/targets/gpu/kernels/include/migraphx/kernels/bit.hpp \
-      --replace-fail "// popcount(~(x | −x))" "// popcount(~(x | -x))"
+        # Fix Unicode minus sign (U+2212) in comment that breaks EMBED_USE=CArrays
+        # The embed mechanism generates char[] arrays that can't store unicode −
+        # which has values >127
+        substituteInPlace src/targets/gpu/kernels/include/migraphx/kernels/bit.hpp \
+          --replace-fail "// popcount(~(x | −x))" "// popcount(~(x | -x))"
   ''
   + lib.optionalString (!buildDocs) ''
     substituteInPlace CMakeLists.txt \
