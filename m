From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: document more options
Date: Mon, 10 Aug 2026 10:50:52 +0000
Message-ID: <551094.patch.11024d54fcec@nixpkgs.nixlore.dev>
In-Reply-To: <551094@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094/commits/11024d54fcec87629126acb45155ee8a87c7902f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/config.nix | 110 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 058e383e0b7a..5fa7f64ccf2e 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -249,6 +249,30 @@ let
       '';
     };
 
+    allowNonSource = mkOption {
+      type = types.bool;
+      default = true;
+      # getEnv part is in check-meta.nix
+      defaultText = literalExpression ''
+        let envVar = getEnv "NIXPKGS_ALLOW_NONSOURCE"; in envVar != "" then envVar != "0" else config.allowNonSource
+      '';
+      description = ''
+        Whether to allow packages that are not built from source.
+      '';
+    };
+
+    allowNonSourcePredicate = mkOption {
+      type = types.functionTo types.bool;
+      default = x: false;
+      defaultText = literalExpression "x: false";
+      description = ''
+        Allow granular checks to allow only some non-source-built packages.
+      '';
+      example = literalExpression ''
+        pkg: !(lib.lists.any (p: !p.isSource && p != lib.sourceTypes.binaryFirmware) pkg.meta.sourceProvenance);
+      '';
+    };
+
     allowUnfree = mkOption {
       type = types.bool;
       default = false;
@@ -278,6 +302,16 @@ let
       '';
     };
 
+    allowUnfreePredicate = mkOption {
+      type = types.functionTo types.bool;
+      default = x: false;
+      defaultText = literalExpression "x: false";
+      description = ''
+        Allow granular checks to allow only some unfree packages.
+      '';
+      example = literalExpression ''pkg: builtins.elem (lib.getName pkg) [ "vscode" ]'';
+    };
+
     allowBroken = mkOption {
       type = types.bool;
       default = false;
@@ -290,6 +324,16 @@ let
       '';
     };
 
+    permittedInsecurePackages = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Whether to allow specific insecure packages.
+
+        See [Installing insecure packages](https://nixos.org/manual/nixpkgs/stable/#sec-allow-insecure) in the NixOS manual.
+      '';
+    };
+
     allowUnsupportedSystem = mkOption {
       type = types.bool;
       default = false;
@@ -421,6 +465,14 @@ let
       '';
     };
 
+    checkMetaRecursively = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to check meta recursively through dependencies.
+      '';
+    };
+
     recursionMode = mkOption {
       type = types.uniq (
         types.enum [
@@ -469,6 +521,16 @@ let
       '';
     };
 
+    android_sdk.accept_license = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        If the Android SDK Platform-Tools license has been accepted.
+
+        Please go to <https://developer.android.com/tools/releases/platform-tools> and download the SDK Platform-Tools for Linux to see the license.
+      '';
+    };
+
     microsoftVisualStudioLicenseAccepted = mkOption {
       type = types.bool;
       default = false;
@@ -498,6 +560,54 @@ let
       '';
     };
 
+    packageOverrides = mkOption {
+      type = types.functionTo types.attrs;
+      default = pkgs: { };
+      description = ''
+        A function to replace or add packages in `pkgs` expects an attrset to be returned when called.
+      '';
+    };
+
+    perlPackageOverrides = mkOption {
+      type = types.functionTo types.attrs;
+      default = pkgs: { };
+      description = ''
+        The same as `packageOverrides` but for packages in the perl package set.
+      '';
+    };
+
+    inHydra = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Wether to change the log format to the one used in Hydra.
+      '';
+    };
+
+    allowlistedLicenses = mkOption {
+      type = types.listOf types.anything; # TODO: use license type ones we have that in check-meta
+      default = [ ];
+      description = ''
+        License which are allowed to be used.
+      '';
+    };
+
+    blocklistedLicenses = mkOption {
+      type = types.listOf types.anything; # TODO: use license type ones we have that in check-meta
+      default = [ ];
+      description = ''
+        License which are not allowed to be used.
+      '';
+    };
+
+    stdenv.userHook = mkMassRebuild {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Global user hook, can be used to define global build flags.
+      '';
+    };
+
     problems = (import ../stdenv/generic/problems.nix { inherit lib; }).configOptions;
   };
 
