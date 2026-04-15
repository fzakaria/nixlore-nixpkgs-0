From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Wed, 15 Apr 2026 10:14:23 +0000
Message-ID: <498612.c4251163458@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4251163458
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are now using a more direct method to set the default value for the `package` option. There are no semantic or functional changes.
```diff
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 8a175db7f878..5a4c1788380a 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -341,7 +341,9 @@ in

       package = lib.mkOption {
         type = lib.types.package;
-        example = "config.boot.kernelPackages.nvidiaPackages.legacy_470";
+        default = nvidiaPackages.${cfg.branch};
+        defaultText = lib.literalExpression "config.boot.kernelPackages.nvidiaPackages.\${config.hardware.nvidia.branch}";
+        example = lib.literalExpression "config.boot.kernelPackages.nvidiaPackages.legacy_470";
         description = ''
           The NVIDIA driver package to use.

@@ -419,7 +421,6 @@ in
               '';
             }
           ];
-          hardware.nvidia.package = lib.mkDefault nvidiaPackages.${cfg.branch};
           boot = {
             blacklistedKernelModules = [
               "nouveau"
```
