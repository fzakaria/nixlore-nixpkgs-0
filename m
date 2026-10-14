From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] rocmPackages.rocshmem: move to rocm-systems monorepo, fix device bitcode
Date: Wed, 14 Oct 2026 04:44:09 +0000
Message-ID: <573885.patch.1b422cc10197@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/1b422cc10197fe7a3e27bbd4478e7504cd42d023
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocSHMEM moved into the rocm-systems monorepo in ROCm 10. Switch to the
sparse-checkout source and fix its device-bitcode build:
cmake/DeviceBitcode.cmake compiles device-side .bc with a manual clang
command whose -I list omits the HSA headers (the host librocshmem.a gets
them via the hsa-runtime64 link interface), so the bitcode build failed
with "'hsa/hsa.h' file not found". Add rocm-runtime's include dir to the
bitcode flags.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/rocshmem/default.nix         | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocshmem/default.nix b/pkgs/development/rocm-modules/rocshmem/default.nix
index 33c8f4cce5a4..57cfbc371b08 100644
--- a/pkgs/development/rocm-modules/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/rocshmem/default.nix
@@ -17,14 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocshmem${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocSHMEM";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-7TiUABwCVPvosoLdR8zN+QGiX+OD7iD+HKMLnGMmRYA=";
+    # rocSHMEM lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocshmem"
+      "shared"
+    ];
+    hash = "sha256-uVUHYyJbaE5vauN1mczLf7rYNxRSD93eJDIDbzbYzHs=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocshmem";
 
   nativeBuildInputs = [
     cmake
@@ -39,6 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
     mpi
   ];
 
+  # rocSHMEM compiles device-side bitcode (cmake/DeviceBitcode.cmake)
+  # with a manual clang command whose -I list only covers rocSHMEM's own headers
+  # (+ MPI). Unlike the host librocshmem.a target — which gets HSA headers from the
+  # hsa-runtime64::hsa-runtime64 link interface — that command never sees
+  # <hsa/hsa.h> (util.hpp), so the bitcode build fails with "'hsa/hsa.h' file not
+  # found". Add rocm-runtime's include dir to the bitcode flags.
+  postPatch = ''
+    substituteInPlace cmake/DeviceBitcode.cmake \
+      --replace-fail \
+        '-Xclang -mcode-object-version=none' \
+        '-Xclang -mcode-object-version=none
+    -I${rocm-runtime}/include'
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
