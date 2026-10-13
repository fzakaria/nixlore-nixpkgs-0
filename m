From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moltenvk: use a custom namespace for SPIRV-Cross
Date: Tue, 13 Oct 2026 16:14:44 +0000
Message-ID: <573645.patch.77dc2d6e0f09@nixpkgs.nixlore.dev>
In-Reply-To: <573645@nixpkgs.nixlore.dev>
References: <573645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573645/commits/77dc2d6e0f094085efff6d8da39923abace53fd1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/485083
---
 pkgs/by-name/mo/moltenvk/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index adc664b83fe8..0beaf31c2762 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -19,6 +19,15 @@
   enablePrivateAPIUsage ? true,
 }:
 
+let
+  # SPIRV-Cross is statically linked. Use the MoltenVK custom namespace to avoid conflicts with applications
+  # that vendor SPIRV-Cross and don’t use a custom namespace.
+  # Fixes https://github.com/NixOS/nixpkgs/issues/485083
+  MKV_spirv-cross = spirv-cross.override {
+    withSpirvCrossNamespaceOverride = "MVK_spirv_cross";
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "MoltenVK";
   version = "1.4.2";
@@ -29,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     apple-sdk_26
     cereal
     glslang
-    spirv-cross
+    MKV_spirv-cross
     spirv-headers
     spirv-tools
     vulkan-headers
@@ -74,9 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       # to avoid accidentally corrupting the project.
       sed -E -e '/(children|files) = /,/;/{/xcframework/d}' \
         -i "$proj/$proj.xcodeproj/project.pbxproj"
-      # Ensure the namespace used is consistent with the spirv-cross package in nixpkgs.
-      substituteInPlace "$proj/$proj.xcodeproj/project.pbxproj" \
-        --replace-fail SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross SPIRV_CROSS_NAMESPACE_OVERRIDE=spirv_cross
     done
     substituteInPlace MoltenVKShaderConverter/MoltenVKShaderConverter.xcodeproj/project.pbxproj \
       --replace-fail MetalGLShaderConverterTool MoltenVKShaderConverter \
