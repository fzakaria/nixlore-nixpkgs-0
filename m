From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: fix vulkan build, modernize
Date: Sat, 28 Nov 2026 22:17:34 +0000
Message-ID: <594747.patch.0b17397da616@nixpkgs.nixlore.dev>
In-Reply-To: <594747@nixpkgs.nixlore.dev>
References: <594747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594747/commits/0b17397da6162e2c82ab9a63d16757391cc3062e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 4973e95ea7f0..cd0bf41c609e 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -23,6 +23,7 @@
   shaderc,
   vulkan-headers,
   vulkan-loader,
+  spirv-headers,
   spirv-tools,
 
   metalSupport ? stdenv.hostPlatform.isDarwin,
@@ -43,6 +44,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
   version = "master-1104-5dcfa79";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -64,6 +68,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ optionals cudaSupport [
     (cudaPackages.cuda_nvcc)
     autoAddDriverRunpath
+  ]
+  ++ optionals vulkanSupport [
+    shaderc
   ];
 
   buildInputs =
@@ -84,7 +91,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       ]
     ))
     ++ (optionals vulkanSupport [
-      shaderc
+      spirv-headers
       vulkan-headers
       vulkan-loader
       spirv-tools
@@ -111,12 +118,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ]
   ++ optionals rocmSupport [
+    (cmakeFeature "CMAKE_HIP_COMPILER" "${rocmPackages.clr.hipClangPath}/clang++")
     (cmakeFeature "CMAKE_HIP_ARCHITECTURES" (builtins.concatStringsSep ";" rocmGpuTargets))
   ];
 
   meta = {
     description = "Stable Diffusion inference in pure C/C++";
     homepage = "https://github.com/leejet/stable-diffusion.cpp";
+    changelog = "https://github.com/leejet/stable-diffusion.cpp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "sd";
     maintainers = with lib.maintainers; [
