From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gamescope: correct executable only deps
Date: Sat, 04 Oct 2025 22:12:27 +0000
Message-ID: <448655.patch.d655901d6b55@nixpkgs.nixlore.dev>
In-Reply-To: <448655@nixpkgs.nixlore.dev>
References: <448655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448655/commits/d655901d6b55bd38791dc04c0a20372b27935c81
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This significantly shrinks the build closure of gamescope-wsi on i686.

(cherry picked from commit 207a3e468b6e1014711f0b34fddf68d162d81426)
---
 pkgs/by-name/ga/gamescope/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index fc9286bf22b9..8c9bff5a8e87 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -108,10 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     ninja
     wayland-scanner
-    # For `libdisplay-info`
-    python3
-    hwdata
-    edid-decode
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
+    edid-decode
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
 
