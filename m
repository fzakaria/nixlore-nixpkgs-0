From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvino: fix Level Zero and driver runpath
Date: Sun, 04 Oct 2026 17:55:06 +0000
Message-ID: <570230.patch.145d5698645f@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230/commits/145d5698645f0e108b7b99b4f88c04aec6db345b
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets the NPU plugin dlopen the Level Zero loader. Also switch to
autoAddDriverRunpath, since addDriverRunpath was never called.

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/op/openvino/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index dbe6c94a4171..777a2ea533fe 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -5,7 +5,7 @@
   cudaSupport ? opencv.cudaSupport or false,
 
   # build
-  addDriverRunpath,
+  autoAddDriverRunpath,
   autoPatchelfHook,
   cmake,
   git,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     # order matters here: autoAddDriverRunpath must run after autoPatchelfHook, otherwise the RUNPATH will end up being wrong
     autoPatchelfHook
-    addDriverRunpath
+    autoAddDriverRunpath
 
     cmake
     git
@@ -161,6 +161,9 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_cudart
   ];
 
+  # OpenVINO's shared libraries dlopen Level Zero; preserve its lookup path.
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [ "${getLib level-zero}/lib" ];
+
   enableParallelBuilding = true;
 
   postInstall = ''
