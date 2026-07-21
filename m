From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Tue, 21 Jul 2026 11:02:26 +0000
Message-ID: <539636.rc3621532625@nixpkgs.nixlore.dev>
In-Reply-To: <539636.rc3621489169@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev> <539636.rc3621489169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r3621532625
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -259,6 +269,23 @@
> [...]
> +            # ignored, as the loader queries the driver directly.
> +            vulkan-icd-manifest = pkgs.writeText "nvidia-icd.json" (
> +              builtins.toJSON {
> +                file_format_version = "1.0.0";
> +                ICD = {
> +                  library_path = "libGLX_nvidia.so.0";
> +                  api_version = "1.3.0";
> +                };

I have confirmed locally that this works just as well:

```diff
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -269,23 +269,6 @@
         nvidia-container-toolkit.mounts =
           let
             nvidia-driver = config.hardware.nvidia.package;
-            egl-vendor-manifest = pkgs.writeText "nvidia-egl-vendor.json" (
-              builtins.toJSON {
-                file_format_version = "1.0.0";
-                ICD.library_path = "libEGL_nvidia.so.0";
-              }
-            );
-            # api_version is required by the Vulkan loader but its value is
-            # ignored, as the loader queries the driver directly.
-            vulkan-icd-manifest = pkgs.writeText "nvidia-icd.json" (
-              builtins.toJSON {
-                file_format_version = "1.0.0";
-                ICD = {
-                  library_path = "libGLX_nvidia.so.0";
-                  api_version = "1.3.0";
-                };
-              }
-            );
           in
           (lib.mkMerge [
             [
@@ -344,11 +327,11 @@
             ])
             (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-graphics-config [
               {
-                hostPath = "${egl-vendor-manifest}";
+                hostPath = "${pkgs.addDriverRunpath.driverLink}/share/glvnd/egl_vendor.d/10_nvidia.json";
                 containerPath = "/usr/share/glvnd/egl_vendor.d/10_nvidia.json";
               }
               {
-                hostPath = "${vulkan-icd-manifest}";
+                hostPath = "${pkgs.addDriverRunpath.driverLink}/share/vulkan/icd.d/nvidia_icd.json";
                 containerPath = "/usr/share/vulkan/icd.d/nvidia_icd.json";
               }
             ])
```
