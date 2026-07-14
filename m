From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: enable strictDeps, __structuredAttrs
Date: Tue, 14 Jul 2026 18:48:41 +0000
Message-ID: <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907/commits/5a4b81602a8980e51d58f93700fd472ba7e71b5c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index e4f885f60f5f..947e4c2f5106 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -91,6 +91,7 @@
   intel-llvm,
   intel-graphics-compiler,
   oneapiSupport ? false,
+  opencl-headers,
 }:
 
 let
@@ -126,6 +127,9 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "5.2.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
@@ -254,17 +258,14 @@ stdenv'.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     makeWrapper
+    pkg-config
     python3Packages.wrapPython
+    python3
   ]
   ++ lib.optional oneapiSupport addDriverRunpath
-  ++ lib.optional (!oneapiSupport) llvmPackages.llvm.dev
   ++ lib.optionals cudaSupport [
     addDriverRunpath
     cudaPackages.cuda_nvcc
-  ]
-  ++ lib.optionals waylandSupport [
-    pkg-config
-    wayland-scanner
   ];
 
   buildInputs = [
@@ -301,7 +302,6 @@ stdenv'.mkDerivation (finalAttrs: {
     openxr-loader
     potrace
     pugixml
-    python3
     python3Packages.materialx
     python3Packages.openshadinglanguage
     rubberband
@@ -311,7 +311,9 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optionals oneapiSupport [
     intel-compute-runtime
     intel-llvm
+    opencl-headers
   ]
+  ++ lib.optional (!oneapiSupport) llvmPackages.llvm
   ++ lib.optional embreeSupport embree
   ++ lib.optional rocmSupport rocmPackages.clr
   ++ lib.optional openImageDenoiseSupport (openimagedenoise.override { inherit cudaSupport; })
@@ -347,6 +349,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libxkbcommon
     wayland
     wayland-protocols
+    wayland-scanner
   ]
   ++ lib.optional jackaudioSupport libjack2
   ++ lib.optional spaceNavSupport libspnav
