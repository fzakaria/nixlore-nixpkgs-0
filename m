From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightgbm: fix build, remove `cudatoolkit`
Date: Sun, 04 Oct 2026 03:40:14 +0000
Message-ID: <570038.patch.2ff7d86de582@nixpkgs.nixlore.dev>
In-Reply-To: <570038@nixpkgs.nixlore.dev>
References: <570038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570038/commits/2ff7d86de582ed7d507c8ccc27f4264d3082a108
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/lightgbm/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
index 674ac37cd563..3e3da206aab8 100644
--- a/pkgs/by-name/li/lightgbm/package.nix
+++ b/pkgs/by-name/li/lightgbm/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = lib.optionalString rLibrary "r-" + "lightgbm";
   version = "4.6.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "lightgbm-org";
     repo = "lightgbm";
@@ -95,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
   ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
   ++ lib.optionals openclSupport [
     opencl-headers
@@ -110,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     pandoc
   ];
 
-  buildInputs = [ gtest ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit;
+  buildInputs = [ gtest ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
   propagatedBuildInputs = lib.optionals rLibrary [
     rPackages.data_table
@@ -128,6 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals cudaSupport [
       (lib.cmakeBool "USE_CUDA" true)
       (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe cudaPackages.backendStdenv.cc))
+      (lib.cmakeFeature "CMAKE_CUDA_STANDARD" "14")
+      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+      (lib.cmakeBool "CMAKE_CUDA_RESOLVE_DEVICE_SYMBOLS" true)
     ]
     ++ lib.optionals openclSupport [
       (lib.cmakeBool "USE_GPU" true)
