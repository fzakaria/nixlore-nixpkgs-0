From: "byteforge38" <joseph.mc0803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Mon, 12 Jan 2026 04:57:34 +0000
Message-ID: <479234.patch.d6f8f7b7b1bb@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234/commits/d6f8f7b7b1bbac1f5eba3110a12379857cba6950
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/default.nix   |  2 +-
 pkgs/top-level/config.nix | 48 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 3bc88f59c4bb..53f63245c919 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -43,7 +43,7 @@ in
 # Select the appropriate stages for the platform `system'.
 if crossSystem != localSystem || crossOverlays != [ ] then
   stagesCross
-else if config ? replaceStdenv then
+else if (config.replaceStdenv or null) != null then
   stagesCustom
 else if localSystem.isLinux then
   stagesLinux
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index c8e8a3f58590..757274fd1dc7 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -266,6 +266,38 @@ let
       feature = "build packages with CUDA support by default";
     };
 
+    cudaCapabilities = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        A list of CUDA capabilities to build for.
+
+        Packages may use this option to control device code generation to
+        take advantage of architecture-specific functionality, speed up
+        compile times by producing less device code, or slim package closures.
+
+        For example, you can build for Ada Lovelace GPUs with
+        `cudaCapabilities = [ "8.9" ];`.
+
+        If not provided, the default value is calculated per-package set,
+        derived from a list of GPUs supported by that CUDA version.
+
+        See the [CUDA section](https://nixos.org/manual/nixpkgs/stable/#cuda) in
+        the Nixpkgs manual for more information.
+      '';
+    };
+
+    cudaForwardCompat = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable PTX support for future hardware.
+
+        When enabled, packages will include PTX code that can be JIT-compiled
+        for GPUs newer than those explicitly targeted by `cudaCapabilities`.
+      '';
+    };
+
     replaceBootstrapFiles = mkMassRebuild {
       type = types.functionTo (types.attrsOf types.package);
       default = lib.id;
@@ -294,6 +326,22 @@ let
       '';
     };
 
+    replaceStdenv = mkMassRebuild {
+      type = types.nullOr (types.functionTo types.package);
+      default = null;
+      defaultText = literalExpression "null";
+      description = ''
+        A function to replace the standard environment (stdenv).
+
+        The function receives an attribute set with `pkgs` and should return
+        a stdenv derivation.
+
+        This can be used to globally replace the stdenv with a custom one,
+        for example to use ccache or distcc.
+      '';
+      example = literalExpression "{ pkgs }: pkgs.ccacheStdenv";
+    };
+
     rocmSupport = mkMassRebuild {
       feature = "build packages with ROCm support by default";
     };
