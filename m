From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comfyui: remove cudaPackages_13 override as it is now the default
Date: Tue, 13 Oct 2026 20:35:27 +0000
Message-ID: <573759.patch.aacb8b7afb29@nixpkgs.nixlore.dev>
In-Reply-To: <573759@nixpkgs.nixlore.dev>
References: <573759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573759/commits/aacb8b7afb2908218aed803e0308eeb09191aa14
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `cudaPackages = cudaPackages_13_4` (since
641c46ad838d590cf3ea4dc2aaff0fa7c1bf03f6), so there is no need for this.
Replace it with a broken marker when cudaPackages is too old.
---
 pkgs/by-name/co/comfyui/package.nix | 25 +++----------------------
 1 file changed, 3 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 327004db4017..f109a5ad5b15 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
   callPackage,
-  cudaPackages_13,
   common-updater-scripts,
+  cudaPackages,
   fetchFromGitHub,
   gnutar,
   gzip,
@@ -18,27 +18,7 @@
 let
   # Using overrideScope does not work when using `withPackages appDependencies`
   # and creates a an env without those overrides
-  python = python3.override (
-    {
-      packageOverrides ? (_: _: { }),
-      ...
-    }:
-    {
-      self = python;
-      packageOverrides = lib.composeExtensions packageOverrides (
-        final: prev: {
-          # older cudaPackages are not supported and actively disabled
-          # https://github.com/Comfy-Org/ComfyUI/blob/v0.27.0/comfy/quant_ops.py#L25
-          torch = prev.torch.override {
-            cudaPackages = cudaPackages_13;
-          };
-          triton = prev.triton.override {
-            cudaPackages = cudaPackages_13;
-          };
-        }
-      );
-    }
-  );
+  python = python3;
 
   appDependencies =
     ps:
@@ -191,5 +171,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       SuperSandro2000
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    broken = cudaPackages.cudaOlder "13";
   };
 })
