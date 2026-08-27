From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] voxtype-hip: init
Date: Thu, 27 Aug 2026 19:25:48 +0000
Message-ID: <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
In-Reply-To: <557139@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139/commits/3bf333d7d4656f8bb1f364c98a75cf07b75d4594
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/vo/voxtype-hip/package.nix |  6 ++++++
 pkgs/by-name/vo/voxtype/package.nix     | 22 ++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/vo/voxtype-hip/package.nix

diff --git a/pkgs/by-name/vo/voxtype-hip/package.nix b/pkgs/by-name/vo/voxtype-hip/package.nix
new file mode 100644
index 000000000000..79056e1c8769
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype-hip/package.nix
@@ -0,0 +1,6 @@
+{
+  voxtype,
+  ...
+}@args:
+
+voxtype.override ({ hipSupport = true; } // removeAttrs args [ "voxtype" ])
diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 24fbd380c194..2fced211f6c8 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -36,6 +36,10 @@
   onnxSupport ? false,
   onnxruntime,
 
+  hipSupport ? false,
+  rocmPackages,
+  rocmGpuTargets ? builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets,
+
   waylandSupport ? stdenv.hostPlatform.isLinux,
   waylandRuntimePackages ? [
     dotool
@@ -54,6 +58,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voxtype";
   version = "0.7.5";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "peteonrails";
     repo = "voxtype";
@@ -66,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures =
     [ ]
     ++ lib.optionals vulkanSupport [ "gpu-vulkan" ]
+    ++ lib.optionals hipSupport [ "gpu-hipblas" ]
     ++ lib.optionals onnxSupport [
       "parakeet-load-dynamic"
       "moonshine"
@@ -83,6 +90,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
   ]
+  ++ lib.optionals hipSupport [
+    rocmPackages.clr
+  ]
   ++ lib.optionals vulkanSupport [
     shaderc
     vulkan-headers
@@ -93,6 +103,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     openssl
   ]
+  ++ lib.optionals hipSupport (
+    with rocmPackages;
+    [
+      clr
+      hipblas
+      rocblas
+    ]
+  )
   ++ lib.optionals vulkanSupport [
     vulkan-headers
     vulkan-loader
@@ -110,6 +128,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTFLAGS = lib.optionalString (
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64
     ) "-C target-cpu=x86-64-v3";
+  }
+  // lib.optionalAttrs hipSupport {
+    HIP_PATH = "${rocmPackages.clr}";
+    AMDGPU_TARGETS = rocmGpuTargets;
   };
 
   preBuild = ''
