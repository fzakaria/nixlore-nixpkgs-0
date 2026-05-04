From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-burn: better cudaCapability selection
Date: Mon, 04 May 2026 10:54:25 +0000
Message-ID: <516450.patch.f8950aec3b6e@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450/commits/f8950aec3b6e5c7f9cceb8aef837b1aa9ccb0202
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-burn/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
index 6656b62a626c..77072ae82243 100644
--- a/pkgs/by-name/gp/gpu-burn/package.nix
+++ b/pkgs/by-name/gp/gpu-burn/package.nix
@@ -1,13 +1,15 @@
 {
   lib,
   autoAddDriverRunpath,
-  config,
   cudaPackages,
   fetchFromGitHub,
   nix-update-script,
+
+  config,
+  cudaCapabilities ? cudaPackages.flags.cudaCapabilities,
 }:
 let
-  inherit (lib.lists) last map optionals;
+  inherit (lib.lists) head map optionals;
   inherit (lib.trivial) boolToString;
   inherit (config) cudaSupport;
   inherit (cudaPackages)
@@ -17,7 +19,17 @@ let
     cuda_nvcc
     libcublas
     ;
-  inherit (cudaPackages.flags) cudaCapabilities dropDots isJetsonBuild;
+  inherit (cudaPackages.flags) dropDots isJetsonBuild;
+  cudaCapability = lib.pipe cudaCapabilities [
+    # Filter out *a variants since gpu-burn doesn't use them
+    (builtins.filter (c: !lib.hasSuffix "a" c))
+
+    # 9.0 -> 90
+    (map dropDots)
+
+    # gpu-burn targets a single capability, so pick the first one in the list
+    head
+  ];
 in
 backendStdenv.mkDerivation {
   pname = "gpu-burn";
@@ -58,7 +70,7 @@ backendStdenv.mkDerivation {
   makeFlags = [
     # NOTE: CUDAPATH assumes cuda_cudart is a single output containing all of lib, dev, and stubs.
     "CUDAPATH=${cuda_cudart}"
-    "COMPUTE=${last (map dropDots cudaCapabilities)}"
+    "COMPUTE=${cudaCapability}"
     "IS_JETSON=${boolToString isJetsonBuild}"
   ];
 
@@ -70,8 +82,11 @@ backendStdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+  passthru = {
+    inherit cudaCapability;
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
   };
 
   # NOTE: Certain packages may be missing from cudaPackages on non-Linux platforms. To avoid evaluation failure,
