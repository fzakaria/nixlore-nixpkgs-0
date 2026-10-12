From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cuda-bindings: make gpuCheck follow overrides
Date: Mon, 12 Oct 2026 20:10:04 +0000
Message-ID: <573342.patch.a3f428ab7ec0@nixpkgs.nixlore.dev>
In-Reply-To: <573342@nixpkgs.nixlore.dev>
References: <573342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573342/commits/a3f428ab7ec08169864bccd41be43b5a14e5bdd9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passthru.gpuCheck was built from the cuda-bindings function argument,
the package before any override, so for example
(cuda-bindings.override { cudaPackages = cudaPackages_12_9; }).gpuCheck
tested the default 13.4 build. Build it from finalAttrs.finalPackage
instead, as cuda-cccl does, and drop the now-unused argument.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/python-modules/cuda-bindings/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 55e17e2cf7d7..b04cc65a69be 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -24,9 +24,6 @@
   pytestCheckHook,
   util-linux,
   pyglet,
-
-  # passthru
-  cuda-bindings,
 }:
 
 let
@@ -215,9 +212,9 @@ buildPythonPackage (finalAttrs: {
 
   # Tests need access to a GPU
   doCheck = false;
-  passthru.gpuCheck = cuda-bindings.overridePythonAttrs {
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
     requiredSystemFeatures = [ "cuda" ];
-    doCheck = true;
+    doInstallCheck = true;
   };
 
   meta = {
