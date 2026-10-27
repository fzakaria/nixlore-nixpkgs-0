From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/78] rocmPackages_10.rpp: init at 10.1
Date: Tue, 27 Oct 2026 04:27:08 +0000
Message-ID: <579527.patch.94847cd47803@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/94847cd478030ffb2d130ec0c348addc990685d0
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rpp copy from the previous commit to ROCm 10.1
and add it to the rocmPackages_10 scope.

From the mass bump:
- rocalution, rpp: moved into the rocm-libraries monorepo (sparse

From "rocmPackages.rpp: fix the 10.1.0 build for both backends":

Two failures surfaced by building the full rocmPackages set at 10.1.0:

- The new in-tree test (test_rpp_backend_macro) builds against the rpp
  target, whose public header api/rppdefs.h includes <half.hpp>, but
  HALF::half is linked PRIVATE, so the test cannot find it. Export it as
  a PUBLIC dependency.

- CPU backend only: with -fopenmp the clang driver adds `<clang
  prefix>/../include` as a plain -I to locate omp.h. In the merged
  rocm-toolchain that directory also holds the glibc headers, so
  stdlib.h stops being a system header and clang 24 rejects
  mm_malloc.h's redeclaration of posix_memalign ("missing exception
  specification 'noexcept(true)'" with glibc 2.44). Passing the same
  directory as -isystem makes clang treat it as a system directory
  again. The HIP backend compiles through hipcc, whose prefix has no
  libc headers.

Revised during the split review:

Use a checked substituteInPlace for the public half dependency.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../rocm-modules/10/rpp/default.nix           | 37 ++++++++++++++-----
 2 files changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 6d29b532ea4e..5d1ef605aea2 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -183,6 +183,8 @@ let
 
       migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
 
+      rpp = self.callPackage ./rpp { };
+
       # Even if config.rocmSupport is false we need rocmSupport true
       # version of ucc/ucx in openmpi in this package set
       openmpi = openmpi-orig.override (
diff --git a/pkgs/development/rocm-modules/10/rpp/default.nix b/pkgs/development/rocm-modules/10/rpp/default.nix
index f43c630e470e..00e00f47fca3 100644
--- a/pkgs/development/rocm-modules/10/rpp/default.nix
+++ b/pkgs/development/rocm-modules/10/rpp/default.nix
@@ -19,14 +19,20 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpp-${if useCPU then "cpu" else "hip"}";
 
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rpp";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-6e4JHKFC2dvtSGo9xbQKzIdUwlHB09pr5C/5xHwP3l4=";
+    # rpp lives in the rocm-libraries monorepo since ROCm 10
+    repo = "rocm-libraries";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rpp"
+      "shared"
+    ];
+    hash = "sha256-ZD3gzZhb1n5hSJ6nnYVksuoYEEy+wzaLbh02tMdv8dQ=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rpp";
 
   nativeBuildInputs = [
     cmake
@@ -55,11 +61,24 @@ stdenv.mkDerivation (finalAttrs: {
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ];
 
-  postPatch = lib.optionalString (!useCPU) ''
-    # Bad path
-    substituteInPlace CMakeLists.txt \
-      --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
-  '';
+  # -fopenmp adds the toolchain include dir, which holds glibc's headers, as a
+  # plain -I; keep it a system dir so mm_malloc.h compiles with glibc >= 2.44.
+  env = lib.optionalAttrs useCPU {
+    CXXFLAGS = "-isystem ${stdenv.cc}/include";
+  };
+
+  postPatch =
+    # api/rppdefs.h includes <half.hpp>, so half must be a PUBLIC dependency.
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'set_target_properties(''${PROJECT_NAME} PROPERTIES POSITION_INDEPENDENT_CODE ON)' \
+          $'target_link_libraries(''${PROJECT_NAME} PUBLIC HALF::half)\nset_target_properties(''${PROJECT_NAME} PROPERTIES POSITION_INDEPENDENT_CODE ON)'
+    ''
+    + lib.optionalString (!useCPU) ''
+      # Bad path
+      substituteInPlace CMakeLists.txt \
+        --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
+    '';
 
   postBuild = lib.optionalString buildDocs ''
     python3 -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
