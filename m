From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/nvidia: remove redundant kernel module loads
Date: Fri, 29 May 2026 08:10:22 +0000
Message-ID: <525475.patch.a64b1f7b3ff1@nixpkgs.nixlore.dev>
In-Reply-To: <525475@nixpkgs.nixlore.dev>
References: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475/commits/a64b1f7b3ff1e7aa3d521395174237465305ec37
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 37 ++++---------------------
 1 file changed, 5 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index d1184d1dd14e..4bcaf187862f 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -428,32 +428,11 @@ in
               '';
             }
           ];
-          boot = {
-            blacklistedKernelModules = [
-              "nouveau"
-              "nova_core"
-              "nvidiafb"
-            ];
-
-            # Don't add `nvidia-uvm` to `kernelModules`, because we want
-            # `nvidia-uvm` be loaded only after the GPU device is available, i.e. after `udev` rules
-            # for `nvidia` kernel module are applied.
-            # This matters on Azure GPU instances: https://github.com/NixOS/nixpkgs/pull/267335
-            #
-            # Instead, we use `softdep` to lazily load `nvidia-uvm` kernel module
-            # after `nvidia` kernel module is loaded and `udev` rules are applied.
-            extraModprobeConfig = ''
-              softdep nvidia post: nvidia-uvm
-            '';
-
-            # Exception is the open-source kernel module failing to load nvidia-uvm using softdep
-            # for unknown reasons.
-            # It affects CUDA: https://github.com/NixOS/nixpkgs/issues/334180
-            # Previously nvidia-uvm was explicitly loaded only when xserver was enabled:
-            # https://github.com/NixOS/nixpkgs/pull/334340/commits/4548c392862115359e50860bcf658cfa8715bde9
-            # We are now loading the module eagerly for all users of the open driver (including headless).
-            kernelModules = lib.optionals useOpenModules [ "nvidia_uvm" ];
-          };
+          boot.blacklistedKernelModules = [
+            "nouveau"
+            "nova_core"
+            "nvidiafb"
+          ];
           systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia [
             "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"
           ];
@@ -812,12 +791,6 @@ in
 
           boot = {
             extraModulePackages = if useOpenModules then [ nvidia_x11.open ] else [ nvidia_x11.mod ];
-            # nvidia-uvm is required by CUDA applications.
-            kernelModules = lib.optionals config.services.xserver.enable [
-              "nvidia"
-              "nvidia_modeset"
-              "nvidia_drm"
-            ];
 
             kernelParams = lib.optional (
               config.boot.kernelPackages.kernel.kernelAtLeast "6.2" && !ibtSupport
