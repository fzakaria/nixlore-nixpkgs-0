From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vkquake: fix build with glslang 16
Date: Fri, 24 Oct 2025 15:28:02 +0000
Message-ID: <455269.patch.35c51e32d396@nixpkgs.nixlore.dev>
In-Reply-To: <455269@nixpkgs.nixlore.dev>
References: <455269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455269/commits/35c51e32d3963f2364f7bf8a7696c750fd1dd591
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/qu/quakespasm/vulkan.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/qu/quakespasm/vulkan.nix b/pkgs/by-name/qu/quakespasm/vulkan.nix
index 1f1db3b66a0d..b71f9e69af97 100644
--- a/pkgs/by-name/qu/quakespasm/vulkan.nix
+++ b/pkgs/by-name/qu/quakespasm/vulkan.nix
@@ -1,6 +1,7 @@
 {
   SDL2,
   fetchFromGitHub,
+  fetchpatch2,
   flac,
   glslang,
   gzip,
@@ -20,6 +21,7 @@
   vulkan-loader,
   copyDesktopItems,
   makeDesktopItem,
+  spirv-tools,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vkquake";
@@ -35,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     glslang
+    spirv-tools
     meson
     ninja
     pkg-config
@@ -57,6 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ];
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/Novum/vkQuake/pull/809
+      url = "https://github.com/Novum/vkQuake/commit/85ddf2386f15944c26317a763d4044077fc8731f.patch?full_index=1";
+      hash = "sha256-t+atA+ilCwGwLpql5BZO2OF4Xh1KdzRFjOpglTIA/KY=";
+    })
+  ];
+
   mesonFlags = [ "-Ddo_userdirs=enabled" ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
