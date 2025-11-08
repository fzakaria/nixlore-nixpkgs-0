From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] blender: build with OpenShadingLanguage support
Date: Sat, 08 Nov 2025 15:33:28 +0000
Message-ID: <459786.patch.6f1f0a3d5bba@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/6f1f0a3d5bbab84b298575505d6344777a745e7f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should thus also use OpenUSD built with OSL.
---
 pkgs/by-name/bl/blender/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 892c28d1c530..19199e6d468a 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -99,7 +99,6 @@ let
   python3 = python3Packages.python;
   pyPkgsOpenusd = python3Packages.openusd.override (old: {
     opensubdiv = old.opensubdiv.override { inherit cudaSupport; };
-    withOsl = false;
   });
 
   libdecor' = libdecor.overrideAttrs (old: {
@@ -168,7 +167,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_CYCLES_DEVICE_ONEAPI" false)
     (lib.cmakeBool "WITH_CYCLES_DEVICE_OPTIX" cudaSupport)
     (lib.cmakeBool "WITH_CYCLES_EMBREE" embreeSupport)
-    (lib.cmakeBool "WITH_CYCLES_OSL" false)
+    (lib.cmakeBool "WITH_CYCLES_OSL" true)
     (lib.cmakeBool "WITH_HYDRA" openUsdSupport)
     (lib.cmakeBool "WITH_INSTALL_PORTABLE" false)
     (lib.cmakeBool "WITH_JACK" jackaudioSupport)
@@ -268,6 +267,7 @@ stdenv'.mkDerivation (finalAttrs: {
     pugixml
     python3
     python3Packages.materialx
+    python3Packages.openshadinglanguage
     rubberband
     zlib
     zstd
@@ -325,6 +325,7 @@ stdenv'.mkDerivation (finalAttrs: {
     [
       ps.materialx
       ps.numpy_1
+      ps.openshadinglanguage
       ps.requests
       ps.zstandard
     ]
