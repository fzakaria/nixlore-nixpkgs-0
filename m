From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comfyui: compose python packageOverrides with the caller's
Date: Fri, 18 Sep 2026 18:49:30 +0000
Message-ID: <564687.patch.d94ac82717d1@nixpkgs.nixlore.dev>
In-Reply-To: <564687@nixpkgs.nixlore.dev>
References: <564687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564687/commits/d94ac82717d143031e24437bcd100b379f5c62fb
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5 (partly)
---
 pkgs/by-name/co/comfyui/package.nix | 34 ++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 612513421f34..6467e6f835d4 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -12,19 +12,27 @@
 let
   # Using overrideScope does not work when using `withPackages appDependencies`
   # and creates a an env without those overrides
-  python = python3.override {
-    self = python;
-    packageOverrides = final: prev: {
-      # older cudaPackages are not supported and actively disabled
-      # https://github.com/Comfy-Org/ComfyUI/blob/v0.27.0/comfy/quant_ops.py#L25
-      torch = prev.torch.override {
-        cudaPackages = cudaPackages_13;
-      };
-      triton = prev.triton.override {
-        cudaPackages = cudaPackages_13;
-      };
-    };
-  };
+  python = python3.override (
+    {
+      packageOverrides ? (_: _: { }),
+      ...
+    }:
+    {
+      self = python;
+      packageOverrides = lib.composeExtensions packageOverrides (
+        final: prev: {
+          # older cudaPackages are not supported and actively disabled
+          # https://github.com/Comfy-Org/ComfyUI/blob/v0.27.0/comfy/quant_ops.py#L25
+          torch = prev.torch.override {
+            cudaPackages = cudaPackages_13;
+          };
+          triton = prev.triton.override {
+            cudaPackages = cudaPackages_13;
+          };
+        }
+      );
+    }
+  );
 
   appDependencies =
     ps:
