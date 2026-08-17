From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] shadps4: 0.16.0 -> 0.17.0
Date: Mon, 17 Aug 2026 05:12:26 +0000
Message-ID: <553525.patch.32ac0a370750@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/32ac0a370750786e7cdf427791120468f313d891
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.17.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.16.0...v.0.17.0

(cherry picked from commit 3d43da3db6ce0e201e886765b3d52dfae5c0d608)
---
 pkgs/by-name/sh/shadps4/package.nix | 64 ++++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 250bcf430d9a..4a3df8dc495b 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
+  fetchpatch2,
   makeWrapper,
 
   nixosTests,
@@ -12,7 +13,9 @@
   cryptopp,
   ffmpeg,
   fmt,
+  freetype,
   half,
+  httplib,
   jack2,
   libdecor,
   libpng,
@@ -21,6 +24,7 @@
   libusb1,
   magic-enum,
   minimp3,
+  miniupnpc,
   miniz,
   nlohmann_json,
   libgbm,
@@ -49,27 +53,37 @@
   vulkan-memory-allocator,
   xbyak,
   xxhash,
+  zarchive,
+  zstd,
   zlib,
   nix-update-script,
+
+  withRpc ? true,
 }:
 
+let
+  abseilCppSrc = fetchFromGitHub {
+    owner = "abseil";
+    repo = "abseil-cpp";
+    tag = "20250512.1";
+    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
+  };
+in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-SavSUHtnJeRi2mzIyUhLfLk37Y/PSuI3bbbqWA7qVbg=";
+    hash = "sha256-Z3UwxK+0D3RXKTM0ybYG4U42bInjF05KlMXzxN4UcNg=";
 
     postCheckout = ''
-      cd "$out"
-
-      git rev-parse --short=8 HEAD > $out/COMMIT
-      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
+      date -u -d "@$(git -C "$out" log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
 
-      git -C externals submodule update --init --recursive \
+      git -C "$out/externals" submodule update --init --recursive \
         glslang \
         zydis \
         sirit \
@@ -83,10 +97,20 @@ clangStdenv.mkDerivation (finalAttrs: {
         aacdec/fdk-aac \
         spdlog \
         libressl \
-        ImGuiFileDialog
+        ImGuiFileDialog \
+        protobuf
     '';
   };
 
+  patches = [
+    # https://github.com/shadps4-emu/shadPS4/pull/4786
+    (fetchpatch2 {
+      name = "use-system-zarchive.patch";
+      url = "https://github.com/shadps4-emu/shadPS4/commit/71c48b43570ac8df545d3d96261b0ec7fa37c808.patch?full_index=1";
+      hash = "sha256-MQiw+DGi/85nTSAVrNw2GmwhbBD7/Xy3lCIDMg1HxxU=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/common/scm_rev.cpp.in \
       --replace-fail @APP_VERSION@ ${finalAttrs.version} \
@@ -96,6 +120,15 @@ clangStdenv.mkDerivation (finalAttrs: {
       --replace-fail @BUILD_DATE@ $(cat SOURCE_DATE_EPOCH)
   '';
 
+  # System Zstd is not linked by default
+  env.NIX_LDFLAGS = "-lzstd";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
   buildInputs = [
     alsa-lib
     boost
@@ -103,7 +136,9 @@ clangStdenv.mkDerivation (finalAttrs: {
     cryptopp
     ffmpeg
     fmt
+    freetype
     half
+    httplib
     jack2
     libdecor
     libpng
@@ -120,6 +155,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxtst
     magic-enum
     minimp3
+    miniupnpc
     miniz
     libgbm
     nlohmann_json
@@ -139,17 +175,17 @@ clangStdenv.mkDerivation (finalAttrs: {
     vulkan-memory-allocator
     xbyak
     xxhash
+    zarchive
+    zstd
     zlib
   ];
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
   cmakeFlags = [
+    (lib.cmakeBool "ENABLE_DISCORD_RPC" withRpc)
+    (lib.cmakeBool "ENABLE_TESTS" false)
     (lib.cmakeBool "ENABLE_UPDATER" false)
+    (lib.cmakeBool "ENABLE_SYSTEM_LIBRARIES" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSL" "${abseilCppSrc}")
   ];
 
   # Still in development, help with debugging
