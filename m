From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/nvidia: remove kernel parameters that are already set by default
Date: Fri, 29 May 2026 08:10:25 +0000
Message-ID: <525475.patch.21b3d93562d4@nixpkgs.nixlore.dev>
In-Reply-To: <525475@nixpkgs.nixlore.dev>
References: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475/commits/21b3d93562d4a0aa9b33c4774bd773547b196936
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 0fc17fe761c8..834fed90c6b2 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -774,20 +774,26 @@ in
               "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
 
           hardware.nvidia.moduleParams = lib.mkMerge (
-            lib.optional (offloadCfg.enable || cfg.modesetting.enable) { nvidia-drm.modeset = 1; }
+            lib.optional (cfg.modesetting.enable && lib.versionOlder cfg.package.version "595") {
+              nvidia-drm.modeset = 1;
+            }
             ++ lib.optional (
-              (offloadCfg.enable || cfg.modesetting.enable) && lib.versionAtLeast cfg.package.version "545"
+              cfg.modesetting.enable
+              && lib.versionAtLeast cfg.package.version "545"
+              && lib.versionOlder cfg.package.version "570"
             ) { nvidia-drm.fbdev = 1; }
-            ++ lib.optional (cfg.powerManagement.enable && cfg.powerManagement.kernelSuspendNotifier) {
-              nvidia.NVreg_UseKernelSuspendNotifiers = 1;
-            }
-            ++ lib.optional cfg.powerManagement.enable { nvidia.NVreg_PreserveVideoMemoryAllocations = 1; }
+            ++ lib.optional cfg.powerManagement.enable (
+              if cfg.powerManagement.kernelSuspendNotifier then
+                { nvidia.NVreg_UseKernelSuspendNotifiers = 1; }
+              else
+                { nvidia.NVreg_PreserveVideoMemoryAllocations = 1; }
+            )
             ++ lib.optional (
               useOpenModules
               && lib.versionAtLeast cfg.package.version "515.43.04"
               && lib.versionOlder cfg.package.version "545.23.06"
             ) { nvidia.NVreg_OpenRmEnableUnsupportedGpus = 1; }
-            ++ lib.optional cfg.powerManagement.finegrained { nvidia.NVreg_DynamicPowerManagement = "0x02"; }
+            ++ lib.optional cfg.powerManagement.finegrained { nvidia.NVreg_DynamicPowerManagement = 2; }
           );
 
           boot = {
