From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsfg-vk: 1.0.0 -> 2.0.0
Date: Wed, 30 Sep 2026 15:52:08 +0000
Message-ID: <568716.patch.de8083b3225d@nixpkgs.nixlore.dev>
In-Reply-To: <568716@nixpkgs.nixlore.dev>
References: <568716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568716/commits/de8083b3225d4c32ff33dc7703f6a71f913b67d6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsfg-vk/package.nix | 55 +++++++++++++++++------------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
index ae33cddcc9bf..9ecd8487d175 100644
--- a/pkgs/by-name/ls/lsfg-vk/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk/package.nix
@@ -1,31 +1,23 @@
 {
   lib,
-  fetchFromGitHub,
+  stdenv,
+  fetchgit,
   cmake,
   vulkan-headers,
-  llvmPackages,
+  vulkan-loader,
 }:
 
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lsfg-vk";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "PancakeTAS";
-    repo = "lsfg-vk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hWpuPH7mKbeMaLaRUwtlkNLy4lOnJEe+yd54L7y2kV0=";
-    fetchSubmodules = true;
-  };
+  version = "2.0.0";
 
-  postPatch = ''
-    substituteInPlace VkLayer_LS_frame_generation.json \
-      --replace-fail "liblsfg-vk.so" "$out/lib/liblsfg-vk.so"
-  '';
+  src = fetchgit {
+    url = "https://git.lsfg-vk.dev/lsfg-vk.git";
+    tag = finalAttrs.version;
+    hash = "sha256-vp0/adJdVV73C2RFjcEE90KjWiZJQhiqqOlYQ89RG+Y=";
+  };
 
   nativeBuildInputs = [
-    llvmPackages.clang-tools
-    llvmPackages.libllvm
     cmake
   ];
 
@@ -33,12 +25,31 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "LSFGVK_LAYER_LIBRARY_PATH" "${placeholder "out"}/lib/liblsfg-vk-layer.so")
+    (lib.cmakeBool "LSFGVK_MANAGED" true)
+  ];
+
+  /*
+    Installed lsfg-vk-layer version: terminate called after throwing an instance of 'std::runtime_error'
+    what():  Failed to load vulkan library!
+  */
+  postFixup = ''
+    patchelf --add-rpath "${lib.getLib vulkan-loader}/lib" "$out/bin/lsfg-vk-cli"
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Vulkan layer for frame generation (Requires owning Lossless Scaling)";
-    homepage = "https://github.com/PancakeTAS/lsfg-vk/";
-    changelog = "https://github.com/PancakeTAS/lsfg-vk/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    homepage = "https://lsfg-vk.dev/";
+    license = lib.licenses.cc-by-nc-nd-40;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pabloaul ];
+    maintainers = with lib.maintainers; [
+      Gliczy
+      pabloaul
+    ];
+    mainProgram = "lsfg-vk-cli";
   };
 })
