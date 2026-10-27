From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] rocmPackages_10.rocshmem: init at 10.1
Date: Tue, 27 Oct 2026 04:26:06 +0000
Message-ID: <579518.patch.14d572ee4a47@nixpkgs.nixlore.dev>
In-Reply-To: <579518@nixpkgs.nixlore.dev>
References: <579518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579518/commits/14d572ee4a471f8e05d1122a6bd15736bbf7f288
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocshmem copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocshmem: move to rocm-systems monorepo, fix device
bitcode":

rocSHMEM moved into the rocm-systems monorepo in ROCm 10. Switch to the
sparse-checkout source and fix its device-bitcode build:
cmake/DeviceBitcode.cmake compiles device-side .bc with a manual clang
command whose -I list omits the HSA headers (the host librocshmem.a gets
them via the hsa-runtime64 link interface), so the bitcode build failed
with "'hsa/hsa.h' file not found". Add rocm-runtime's include dir to the
bitcode flags.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 ++
 .../rocm-modules/10/rocshmem/default.nix      | 23 +++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index fc166698fcda..ca6fa75dbb7f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -107,6 +107,8 @@ let
 
       rccl = self.callPackage ./rccl { };
 
+      rocshmem = self.callPackage ./rocshmem { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/rocshmem/default.nix b/pkgs/development/rocm-modules/10/rocshmem/default.nix
index 33c8f4cce5a4..c18d6c77da49 100644
--- a/pkgs/development/rocm-modules/10/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/10/rocshmem/default.nix
@@ -17,14 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocshmem${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocSHMEM";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-7TiUABwCVPvosoLdR8zN+QGiX+OD7iD+HKMLnGMmRYA=";
+    # rocSHMEM lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocshmem"
+      "shared"
+    ];
+    hash = "sha256-uVUHYyJbaE5vauN1mczLf7rYNxRSD93eJDIDbzbYzHs=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocshmem";
 
   nativeBuildInputs = [
     cmake
@@ -39,6 +45,15 @@ stdenv.mkDerivation (finalAttrs: {
     mpi
   ];
 
+  # The device bitcode command does not see the HSA headers the host target gets.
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
