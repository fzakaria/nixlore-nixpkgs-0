From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamescope: correct executable only deps
Date: Wed, 30 Jul 2025 06:32:31 +0000
Message-ID: <429538.patch.207a3e468b6e@nixpkgs.nixlore.dev>
In-Reply-To: <429538@nixpkgs.nixlore.dev>
References: <429538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429538/commits/207a3e468b6e1014711f0b34fddf68d162d81426
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This significantly shrinks the build closure of gamescope-wsi on i686.
---
 pkgs/by-name/ga/gamescope/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index dbf31559e10d..3fbe1a1744a7 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -108,10 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     ninja
     wayland-scanner
-    # For `libdisplay-info`
-    python3
-    hwdata
-    v4l-utils
+
     # For OpenVR
     cmake
 
@@ -121,6 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableExecutable [
     makeBinaryWrapper
     glslang
+
+    # For `libdisplay-info`
+    python3
+    hwdata
+    v4l-utils
   ];
 
   buildInputs = [
@@ -130,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
     vulkan-loader
-    luajit
   ]
   ++ lib.optionals enableWsi [
     vulkan-headers
@@ -160,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       pixman
       libcap
       lcms
+      luajit
     ]
   );
 
