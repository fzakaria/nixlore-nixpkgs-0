From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayvr: add optional whisper support
Date: Fri, 04 Dec 2026 23:37:04 +0000
Message-ID: <597718.patch.1af4d6de08cf@nixpkgs.nixlore.dev>
In-Reply-To: <597718@nixpkgs.nixlore.dev>
References: <597718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597718/commits/1af4d6de08cff3f87abc468c33e9756306759ec7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c8e1f21c16f3864f9b3a7523df1395c8f71b9db)
---
 pkgs/by-name/wa/wayvr/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 0da125a964c9..97acb7c00408 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -1,6 +1,7 @@
 {
   alsa-lib,
   autoPatchelfHook,
+  cmake,
   dav1d,
   dbus,
   fetchFromGitHub,
@@ -26,11 +27,13 @@
   shaderc,
   stdenv,
   testers,
+  vulkan-headers,
   vulkan-loader,
   wayland,
   wayvr,
   xwayland-satellite,
   withOpenVR ? !stdenv.hostPlatform.isAarch64,
+  withWhisper ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayvr";
@@ -55,6 +58,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     rustPlatform.bindgenHook
     autoPatchelfHook
+  ]
+  ++ lib.optionals withWhisper [
+    # Unfortunately whisper-rs-sys does not seem to have an option to
+    # link against system whisper.cpp
+    cmake
+    shaderc
   ];
 
   buildInputs = [
@@ -78,7 +87,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     vulkan-loader
   ]
-  ++ lib.optionals withOpenVR [ openvr ];
+  ++ lib.optionals withOpenVR [ openvr ]
+  ++ lib.optionals withWhisper [ vulkan-headers ];
 
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
@@ -98,7 +108,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "x11"
     "wayland"
   ]
-  ++ lib.optionals withOpenVR [ "openvr" ];
+  ++ lib.optionals withOpenVR [ "openvr" ]
+  ++ lib.optionals withWhisper [ "whisper" ];
 
   checkFlags = [ "--skip=test::tests::lang_json_files_contain_all_keys" ];
 
