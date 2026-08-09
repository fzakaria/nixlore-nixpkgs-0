From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:57:40 +0000
Message-ID: <523622.c5232666064@nixpkgs.nixlore.dev>
In-Reply-To: <523622@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5232666064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding the missing options with this patch:
```patch
commit ae1ea753e0d900d0193bfd2e3b3a1eca47bb204e
Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
Date:   Sun, 9 Aug 2026 17:29:41 +0200

    config: add allowNonSource, allowNonSourcePredicate, permittedInsecurePackages, android_sdk.accept_license and allowUnfreePredicate

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 97199162932c..55affd4ba00d 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -254,6 +254,28 @@
       '';
     };
 
+    allowNonSource = mkOption {
+      type = types.bool;
+      default = true;
+      # getEnv part is in check-meta.nix
+      defaultText = literalExpression ''let envVar = getEnv "NIXPKGS_ALLOW_NONSOURCE"; in envVar != "" then envVar != "0" else config.allowNonSource'';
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
@@ -283,6 +305,16 @@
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
@@ -355,6 +387,16 @@
       '';
     };
 
+    permittedInsecurePackages = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      description = ''
+        Whether to allow specific insecure packages.
+
+        See [Installing insecure packages](https://nixos.org/manual/nixpkgs/stable/#sec-allow-insecure) in the NixOS manual.
+      '';
+    };
+
     replaceBootstrapFiles = mkMassRebuild {
       type = types.functionTo (types.attrsOf types.package);
       default = lib.id;
@@ -474,6 +516,16 @@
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
```
but it does not function and I have no good idea why.

I have this ``allowUnfreePredicate = pkg: lib.elem (lib.getName pkg) [ "hplip "];`` simplified but I still get
```
error: Refusing to evaluate package 'hplip-3.26.4' in /nix/store/q86dwvl304yd7hy1q66sc88bd5ac2kir-source/pkgs/by-name/hp/hplip/package.nix:352 because it has an unfree license (‘unfree’)
```
Removing my patch above and doing ``git revert e701ff054bbfdcbd8bfefd4c53c6ab87edad2dd7`` fixes that.

I am also setting nixpkgs.config like ``config = import ../config.nix;`` which before which I changed to config = import ../config.nix { inherit pkgs; }; which when used with this commit reverted, also yields
```
 error: The option `allowNonSource' is defined multiple times while it's expected to be unique.

 Definition values:
 - In `/nix/store/zh08c04chc1ngacnhj45f75j5ygjrc8g-source/flake.nix': false
    - In `/nix/store/wdzkiqnnyl08x973l469ig6s9fnknz9y-source/modules/base.nix': false
```
