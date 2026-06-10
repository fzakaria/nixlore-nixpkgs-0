From: "PandeCode" <pandeshawnbenjamin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgpu-native: 27.0.4.0 -> 29.0.0.0
Date: Wed, 10 Jun 2026 20:05:28 +0000
Message-ID: <530500.patch.9cf5ce4afebc@nixpkgs.nixlore.dev>
In-Reply-To: <530500@nixpkgs.nixlore.dev>
References: <530500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530500/commits/9cf5ce4afebc1f05e64993662dc86773706721e9
X-GitHub-Login: PandeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numerous API changes and new features in webgpu.h spec.
Added pkg-config item.
---
 pkgs/by-name/wg/wgpu-native/package.nix | 34 +++++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
index 9442c26b82df..550d0e82ef0b 100644
--- a/pkgs/by-name/wg/wgpu-native/package.nix
+++ b/pkgs/by-name/wg/wgpu-native/package.nix
@@ -7,17 +7,18 @@
   vulkan-loader,
   nix-update-script,
   callPackage,
+  makePkgconfigItem,
+  copyPkgconfigItems,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wgpu-native";
-  version = "27.0.4.0";
+  version = "29.0.0.0";
 
   src = fetchFromGitHub {
     owner = "gfx-rs";
     repo = "wgpu-native";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XOT6Wx5TfbFzwcSjoyqUwv7mbN0RShaMf99qADmCKxg=";
+    hash = "sha256-XaNNqQ7YcAuINSrG0Ri8qRA7b5iJPTbTKlFutKw2MQU=";
     fetchSubmodules = true;
   };
 
@@ -26,10 +27,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "dev"
   ];
 
-  cargoHash = "sha256-PZHS2lUX6PbIG1xF6jhreGjdtCbS/GWeY1pHhRPo2aU=";
+  cargoHash = "sha256-M0yQhKqs1ifOlh5yDsajMH3P2Qj2rUIqrhUhyl1FKV4=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    copyPkgconfigItems
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
@@ -37,7 +39,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
   ];
 
-  env.WGPU_NATIVE_VERSION = finalAttrs.version;
+  pkgconfigItems = [
+    (makePkgconfigItem {
+      name = "wgpu-native";
+      inherit (finalAttrs) version;
+      inherit (finalAttrs.meta) description;
+      libs = [
+        "-L\${libdir}"
+        "-lwgpu_native"
+      ];
+      cflags = [ "-I\${includedir}" ];
+      variables = {
+        includedir = "@includedir@";
+        libdir = "@libdir@";
+      };
+    })
+  ];
+
+  env = {
+    WGPU_NATIVE_VERSION = finalAttrs.version;
+    # copyPkgconfigItems will substitute these in the pkg-config file
+    includedir = "${placeholder "dev"}/include";
+    libdir = "${placeholder "out"}/lib";
+  };
 
   postInstall = ''
     rm $out/lib/libwgpu_native.a
