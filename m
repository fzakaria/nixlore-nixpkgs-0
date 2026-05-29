From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/nvidia: use cfg.package instead of nvidia_x11 as it cannot be null
Date: Fri, 29 May 2026 08:10:23 +0000
Message-ID: <525475.patch.9be5ff5e5ae2@nixpkgs.nixlore.dev>
In-Reply-To: <525475@nixpkgs.nixlore.dev>
References: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475/commits/9be5ff5e5ae2b4076d4df14f5bff5b7d3fc49b0f
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 93 ++++++++++++-------------
 1 file changed, 46 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 4bcaf187862f..6fa802bfa911 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -6,7 +6,6 @@
 }:
 let
   nvidiaEnabled = lib.elem "nvidia" config.services.xserver.videoDrivers;
-  nvidia_x11 = if cfg.enabled then cfg.package else null;
 
   cfg = config.hardware.nvidia;
 
@@ -20,7 +19,7 @@ let
   reverseSyncCfg = pCfg.reverseSync;
   primeEnabled = syncCfg.enable || reverseSyncCfg.enable || offloadCfg.enable;
   busIDType = lib.types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
-  ibtSupport = useOpenModules || (nvidia_x11.ibtSupport or false);
+  ibtSupport = useOpenModules || (cfg.package.ibtSupport or false);
   settingsFormat = pkgs.formats.keyValue { };
 in
 {
@@ -103,7 +102,7 @@ in
           Requires NVIDIA driver version 595 or newer, and the open source kernel modules.
         ''
         // {
-          default = useOpenModules && lib.versionAtLeast nvidia_x11.version "595";
+          default = useOpenModules && lib.versionAtLeast cfg.package.version "595";
           defaultText = lib.literalExpression ''
             config.hardware.nvidia.open == true && lib.versionAtLeast config.hardware.nvidia.package.version "595"
           '';
@@ -362,7 +361,7 @@ in
         example = true;
         description = "Whether to enable the open source NVIDIA kernel module.";
         type = lib.types.nullOr lib.types.bool;
-        default = if lib.versionOlder nvidia_x11.version "560" then false else null;
+        default = if lib.versionOlder cfg.package.version "560" then false else null;
         defaultText = lib.literalExpression ''
           if lib.versionOlder config.hardware.nvidia.package.version "560" then false else null
         '';
@@ -373,7 +372,7 @@ in
           the GPU System Processor (GSP) on the video card
         ''
         // {
-          default = useOpenModules || lib.versionAtLeast nvidia_x11.version "555";
+          default = useOpenModules || lib.versionAtLeast cfg.package.version "555";
           defaultText = lib.literalExpression ''
             config.hardware.nvidia.open == true || lib.versionAtLeast config.hardware.nvidia.package.version "555"
           '';
@@ -421,7 +420,7 @@ in
               '';
             }
             {
-              assertion = !cfg.open || (nvidia_x11.open != null);
+              assertion = !cfg.open || (cfg.package.open != null);
               message = ''
                 The selected NVIDIA package does not provide open kernel modules.
                 Set hardware.nvidia.open = false or choose a package branch with open module support.
@@ -434,10 +433,10 @@ in
             "nvidiafb"
           ];
           systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia [
-            "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"
+            "L+ /run/nvidia-docker/bin - - - - ${cfg.package.bin}/origBin"
           ];
           services.udev.extraRules = ''
-            KERNEL=="nvidia", RUN+="${nvidia_x11.bin}/bin/nvidia-smi -L"
+            KERNEL=="nvidia", RUN+="${cfg.package.bin}/bin/nvidia-smi -L"
             KERNEL=="nvidia_modeset", RUN+="${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -m"
           '';
           hardware.graphics =
@@ -446,11 +445,11 @@ in
                 "egl-wayland"
               ]
               # GBM support was added in 495.
-              ++ lib.optionals (lib.versionAtLeast nvidia_x11.version "495") [
+              ++ lib.optionals (lib.versionAtLeast cfg.package.version "495") [
                 "egl-gbm"
               ]
               # ICDs below use a new driver interface, which is added in the 560 series drivers.
-              ++ lib.optionals (lib.versionAtLeast nvidia_x11.version "560") [
+              ++ lib.optionals (lib.versionAtLeast cfg.package.version "560") [
                 "egl-wayland2"
                 "egl-x11"
               ];
@@ -461,7 +460,7 @@ in
                   paths = lib.attrVals icd pkgs;
                   # Remediate reversed priorities in pre-595 drivers,
                   # https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793
-                  postBuild = lib.optionalString (lib.versionOlder nvidia_x11.version "595") ''
+                  postBuild = lib.optionalString (lib.versionOlder cfg.package.version "595") ''
                     pushd $out/share/egl/egl_external_platform.d
                     for f in [0-9][0-9]_*; do
                       num=''${f:0:2}
@@ -478,15 +477,15 @@ in
             in
             {
               extraPackages = [
-                nvidia_x11.out
+                cfg.package.out
                 (combineIcdPkgs icd pkgs)
               ];
               extraPackages32 = [
-                nvidia_x11.lib32
+                cfg.package.lib32
                 (combineIcdPkgs icd pkgs.pkgsi686Linux)
               ];
             };
-          environment.systemPackages = [ nvidia_x11.bin ];
+          environment.systemPackages = [ cfg.package.bin ];
         }
 
         # X11
@@ -509,13 +508,13 @@ in
             }
 
             {
-              assertion = offloadCfg.enable -> lib.versionAtLeast nvidia_x11.version "435.21";
+              assertion = offloadCfg.enable -> lib.versionAtLeast cfg.package.version "435.21";
               message = "NVIDIA PRIME render offload is currently only supported on versions >= 435.21.";
             }
 
             {
               assertion =
-                (reverseSyncCfg.enable && pCfg.amdgpuBusId != "") -> lib.versionAtLeast nvidia_x11.version "470.0";
+                (reverseSyncCfg.enable && pCfg.amdgpuBusId != "") -> lib.versionAtLeast cfg.package.version "470.0";
               message = "NVIDIA PRIME render offload for AMD APUs is currently only supported on versions >= 470 beta.";
             }
 
@@ -540,7 +539,7 @@ in
             }
 
             {
-              assertion = cfg.powerManagement.enable -> lib.versionAtLeast nvidia_x11.version "430.09";
+              assertion = cfg.powerManagement.enable -> lib.versionAtLeast cfg.package.version "430.09";
               message = "Required files for driver based power management only exist on versions >= 430.09.";
             }
 
@@ -560,14 +559,14 @@ in
             }
 
             {
-              assertion = cfg.dynamicBoost.enable -> lib.versionAtLeast nvidia_x11.version "510.39.01";
+              assertion = cfg.dynamicBoost.enable -> lib.versionAtLeast cfg.package.version "510.39.01";
               message = "NVIDIA's Dynamic Boost feature only exists on versions >= 510.39.01";
             }
 
             {
               assertion =
                 cfg.powerManagement.kernelSuspendNotifier
-                -> (useOpenModules && lib.versionAtLeast nvidia_x11.version "595");
+                -> (useOpenModules && lib.versionAtLeast cfg.package.version "595");
               message = "NVIDIA driver support for kernel suspend notifiers requires NVIDIA driver version 595 or newer, and the open source kernel modules.";
             }
 
@@ -614,7 +613,7 @@ in
             }
             ++ lib.singleton {
               name = "nvidia";
-              modules = [ nvidia_x11.bin ];
+              modules = [ cfg.package.bin ];
               display = !offloadCfg.enable;
               deviceSection = ''
                 Option "SidebandSocketPath" "/run/nvidia-xdriver/"
@@ -669,19 +668,19 @@ in
               '';
 
           environment.etc = {
-            "nvidia/nvidia-application-profiles-rc" = lib.mkIf nvidia_x11.useProfiles {
-              source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
+            "nvidia/nvidia-application-profiles-rc" = lib.mkIf cfg.package.useProfiles {
+              source = "${cfg.package.bin}/share/nvidia/nvidia-application-profiles-rc";
             };
 
-            # 'nvidia_x11' installs it's files to /run/opengl-driver/...
+            # 'cfg.package' installs it's files to /run/opengl-driver/...
             "egl/egl_external_platform.d".source = "/run/opengl-driver/share/egl/egl_external_platform.d/";
           };
 
           hardware.graphics.extraPackages = lib.optional cfg.videoAcceleration pkgs.nvidia-vaapi-driver;
 
           environment.systemPackages =
-            lib.optional cfg.nvidiaSettings nvidia_x11.settings
-            ++ lib.optional cfg.nvidiaPersistenced nvidia_x11.persistenced
+            lib.optional cfg.nvidiaSettings cfg.package.settings
+            ++ lib.optional cfg.nvidiaPersistenced cfg.package.persistenced
             ++ lib.optional offloadCfg.enableOffloadCmd (
               pkgs.writeShellScriptBin cfg.prime.offload.offloadCmdMainProgram ''
                 export __NV_PRIME_RENDER_OFFLOAD=1
@@ -694,7 +693,7 @@ in
 
           systemd.packages = lib.optional (
             cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier
-          ) nvidia_x11.out;
+          ) cfg.package.out;
 
           systemd.services =
             let
@@ -703,7 +702,7 @@ in
                 path = [ pkgs.kbd ];
                 serviceConfig = {
                   Type = "oneshot";
-                  ExecStart = "${nvidia_x11.out}/bin/nvidia-sleep.sh '${state}'";
+                  ExecStart = "${cfg.package.out}/bin/nvidia-sleep.sh '${state}'";
                 };
                 before = [ "systemd-${state}.service" ];
                 requiredBy = [ "systemd-${state}.service" ];
@@ -733,7 +732,7 @@ in
                     Type = "forking";
                     Restart = "always";
                     PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
+                    ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
                     ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
                   };
                 };
@@ -748,7 +747,7 @@ in
                   serviceConfig = {
                     Type = "dbus";
                     BusName = "nvidia.powerd.server";
-                    ExecStart = "${nvidia_x11.bin}/bin/nvidia-powerd";
+                    ExecStart = "${cfg.package.bin}/bin/nvidia-powerd";
                   };
                 };
               })
@@ -756,9 +755,9 @@ in
 
           services.acpid.enable = true;
 
-          services.dbus.packages = lib.optional cfg.dynamicBoost.enable nvidia_x11.bin;
+          services.dbus.packages = lib.optional cfg.dynamicBoost.enable cfg.package.bin;
 
-          hardware.firmware = lib.optional cfg.gsp.enable nvidia_x11.firmware;
+          hardware.firmware = lib.optional cfg.gsp.enable cfg.package.firmware;
 
           systemd.tmpfiles.rules = [
             # Remove the following log message:
@@ -769,13 +768,13 @@ in
             "d /run/nvidia-xdriver 0770 root users"
           ]
           ++
-            lib.optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
-              "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
+            lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
+              "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
 
           hardware.nvidia.moduleParams = lib.mkMerge (
             lib.optional (offloadCfg.enable || cfg.modesetting.enable) { nvidia-drm.modeset = 1; }
             ++ lib.optional (
-              (offloadCfg.enable || cfg.modesetting.enable) && lib.versionAtLeast nvidia_x11.version "545"
+              (offloadCfg.enable || cfg.modesetting.enable) && lib.versionAtLeast cfg.package.version "545"
             ) { nvidia-drm.fbdev = 1; }
             ++ lib.optional (cfg.powerManagement.enable && cfg.powerManagement.kernelSuspendNotifier) {
               nvidia.NVreg_UseKernelSuspendNotifiers = 1;
@@ -783,14 +782,14 @@ in
             ++ lib.optional cfg.powerManagement.enable { nvidia.NVreg_PreserveVideoMemoryAllocations = 1; }
             ++ lib.optional (
               useOpenModules
-              && lib.versionAtLeast nvidia_x11.version "515.43.04"
-              && lib.versionOlder nvidia_x11.version "545.23.06"
+              && lib.versionAtLeast cfg.package.version "515.43.04"
+              && lib.versionOlder cfg.package.version "545.23.06"
             ) { nvidia.NVreg_OpenRmEnableUnsupportedGpus = 1; }
             ++ lib.optional cfg.powerManagement.finegrained { nvidia.NVreg_DynamicPowerManagement = "0x02"; }
           );
 
           boot = {
-            extraModulePackages = if useOpenModules then [ nvidia_x11.open ] else [ nvidia_x11.mod ];
+            extraModulePackages = if useOpenModules then [ cfg.package.open ] else [ cfg.package.mod ];
 
             kernelParams = lib.optional (
               config.boot.kernelPackages.kernel.kernelAtLeast "6.2" && !ibtSupport
@@ -825,12 +824,12 @@ in
         })
         # Data Center
         (lib.mkIf (cfg.datacenter.enable) {
-          boot.extraModulePackages = if useOpenModules then [ nvidia_x11.open ] else [ nvidia_x11.mod ];
+          boot.extraModulePackages = if useOpenModules then [ cfg.package.open ] else [ cfg.package.mod ];
 
           systemd = {
             tmpfiles.rules =
-              lib.optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
-                "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
+              lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
+                "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
 
             services = lib.mkMerge [
               {
@@ -845,18 +844,18 @@ in
                     TimeoutStartSec = 240;
                     ExecStart =
                       let
-                        # Since these rely on the `nvidia_x11.fabricmanager` derivation, they're
+                        # Since these rely on the `cfg.package.fabricmanager` derivation, they're
                         # unsuitable to be mentioned in the configuration defaults, but they _can_
                         # be overridden in `cfg.datacenter.settings` if needed.
                         fabricManagerConfDefaults = {
-                          TOPOLOGY_FILE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
-                          DATABASE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
+                          TOPOLOGY_FILE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
+                          DATABASE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
                         };
                         nv-fab-conf = settingsFormat.generate "fabricmanager.conf" (
                           fabricManagerConfDefaults // cfg.datacenter.settings
                         );
                       in
-                      "${lib.getExe nvidia_x11.fabricmanager} -c ${nv-fab-conf}";
+                      "${lib.getExe cfg.package.fabricmanager} -c ${nv-fab-conf}";
                     LimitCORE = "infinity";
                   };
                 };
@@ -869,7 +868,7 @@ in
                     Type = "forking";
                     Restart = "always";
                     PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
+                    ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
                     ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
                   };
                 };
@@ -878,8 +877,8 @@ in
           };
 
           environment.systemPackages =
-            lib.optional cfg.datacenter.enable nvidia_x11.fabricmanager
-            ++ lib.optional cfg.nvidiaPersistenced nvidia_x11.persistenced;
+            lib.optional cfg.datacenter.enable cfg.package.fabricmanager
+            ++ lib.optional cfg.nvidiaPersistenced cfg.package.persistenced;
         })
       ]
     );
