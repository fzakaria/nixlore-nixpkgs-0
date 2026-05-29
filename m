From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/nvidia: refactor
Date: Fri, 29 May 2026 08:10:26 +0000
Message-ID: <525475.patch.e21126238fe4@nixpkgs.nixlore.dev>
In-Reply-To: <525475@nixpkgs.nixlore.dev>
References: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475/commits/e21126238fe4bd6a3def41b9e15fb968cbfc68a5
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 813 ++++++++++++------------
 1 file changed, 404 insertions(+), 409 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 834fed90c6b2..b6e9824f22f5 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -432,18 +432,22 @@ in
               '';
             }
           ];
-          boot.blacklistedKernelModules = [
-            "nouveau"
-            "nova_core"
-            "nvidiafb"
-          ];
-          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia [
-            "L+ /run/nvidia-docker/bin - - - - ${cfg.package.bin}/origBin"
-          ];
+
+          boot = {
+            extraModulePackages = if useOpenModules then [ cfg.package.open ] else [ cfg.package.mod ];
+
+            blacklistedKernelModules = [
+              "nouveau"
+              "nova_core"
+              "nvidiafb"
+            ];
+          };
+
           services.udev.extraRules = ''
             KERNEL=="nvidia", RUN+="${cfg.package.bin}/bin/nvidia-smi -L"
             KERNEL=="nvidia_modeset", RUN+="${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -m"
           '';
+
           hardware.graphics =
             let
               icd = [
@@ -460,433 +464,424 @@ in
               ];
               combineIcdPkgs =
                 icd: pkgs:
-                pkgs.symlinkJoin {
-                  name = "nvidia-egl-external-platforms${lib.optionalString pkgs.stdenv.is32bit "-x32"}";
-                  paths = lib.attrVals icd pkgs;
-                  # Remediate reversed priorities in pre-595 drivers,
-                  # https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793
-                  postBuild = lib.optionalString (lib.versionOlder cfg.package.version "595") ''
-                    pushd $out/share/egl/egl_external_platform.d
-                    for f in [0-9][0-9]_*; do
-                      num=''${f:0:2}
-                      rest=''${f:2}
-                      new=$(printf "%02d" $((99 - 10#$num)))
-                      mv -- "$f" "tmp-$new$rest"
-                    done
-                    for f in tmp-*; do
-                      mv -- "$f" "''${f#tmp-}"
-                    done
-                    popd
-                  '';
-                };
+                # Remediate reversed priorities in pre-595 drivers,
+                # https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793
+                if lib.versionOlder cfg.package.version "595" then
+                  [
+                    (pkgs.symlinkJoin {
+                      name = "nvidia-egl-external-platforms${lib.optionalString pkgs.stdenv.is32bit "-x32"}";
+                      paths = lib.attrVals icd pkgs;
+                      postBuild = ''
+                        pushd $out/share/egl/egl_external_platform.d
+                        for f in [0-9][0-9]_*; do
+                          num=''${f:0:2}
+                          rest=''${f:2}
+                          new=$(printf "%02d" $((99 - 10#$num)))
+                          mv -- "$f" "tmp-$new$rest"
+                        done
+                        for f in tmp-*; do
+                          mv -- "$f" "''${f#tmp-}"
+                        done
+                        popd
+                      '';
+                    })
+                  ]
+                else
+                  lib.attrVals icd pkgs;
             in
             {
               extraPackages = [
                 cfg.package.out
-                (combineIcdPkgs icd pkgs)
-              ];
+              ]
+              ++ (combineIcdPkgs icd pkgs);
               extraPackages32 = [
                 cfg.package.lib32
-                (combineIcdPkgs icd pkgs.pkgsi686Linux)
-              ];
+              ]
+              ++ (combineIcdPkgs icd pkgs.pkgsi686Linux);
             };
-          environment.systemPackages = [ cfg.package.bin ];
-        }
-
-        # X11
-        (lib.mkIf nvidiaEnabled {
-          assertions = [
-            {
-              assertion = primeEnabled -> pCfg.intelBusId == "" || pCfg.amdgpuBusId == "";
-              message = "You cannot configure both an Intel iGPU and an AMD APU. Pick the one corresponding to your processor.";
-            }
 
-            {
-              assertion = offloadCfg.enableOffloadCmd -> offloadCfg.enable || reverseSyncCfg.enable;
-              message = "Offload command requires offloading or reverse prime sync to be enabled.";
-            }
-
-            {
-              assertion =
-                primeEnabled -> pCfg.nvidiaBusId != "" && (pCfg.intelBusId != "" || pCfg.amdgpuBusId != "");
-              message = "When NVIDIA PRIME is enabled, the GPU bus IDs must be configured.";
-            }
-
-            {
-              assertion = offloadCfg.enable -> lib.versionAtLeast cfg.package.version "435.21";
-              message = "NVIDIA PRIME render offload is currently only supported on versions >= 435.21.";
-            }
-
-            {
-              assertion =
-                (reverseSyncCfg.enable && pCfg.amdgpuBusId != "") -> lib.versionAtLeast cfg.package.version "470.0";
-              message = "NVIDIA PRIME render offload for AMD APUs is currently only supported on versions >= 470 beta.";
-            }
-
-            {
-              assertion = !(syncCfg.enable && offloadCfg.enable);
-              message = "PRIME Sync and Offload cannot be both enabled";
-            }
-
-            {
-              assertion = !(syncCfg.enable && reverseSyncCfg.enable);
-              message = "PRIME Sync and PRIME Reverse Sync cannot be both enabled";
-            }
-
-            {
-              assertion = !(syncCfg.enable && cfg.powerManagement.finegrained);
-              message = "Sync precludes powering down the NVIDIA GPU.";
-            }
-
-            {
-              assertion = cfg.powerManagement.finegrained -> offloadCfg.enable;
-              message = "Fine-grained power management requires offload to be enabled.";
-            }
-
-            {
-              assertion = cfg.powerManagement.enable -> lib.versionAtLeast cfg.package.version "430.09";
-              message = "Required files for driver based power management only exist on versions >= 430.09.";
-            }
-
-            {
-              assertion = cfg.gsp.enable -> (cfg.package ? firmware);
-              message = "This version of NVIDIA driver does not provide a GSP firmware.";
-            }
-
-            {
-              assertion = useOpenModules -> (cfg.package ? open);
-              message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver.";
-            }
+          environment.systemPackages = [
+            cfg.package.bin
+          ]
+          ++ lib.optional cfg.nvidiaPersistenced cfg.package.persistenced;
 
-            {
-              assertion = useOpenModules -> cfg.gsp.enable;
-              message = "The GSP cannot be disabled when using the opensource kernel driver.";
-            }
+          systemd = {
+            tmpfiles.rules =
+              lib.optional config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${cfg.package.bin}/origBin"
+              ++
+                lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
+                  "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
+
+            services.nvidia-persistenced = lib.mkIf cfg.nvidiaPersistenced {
+              description = "NVIDIA Persistence Daemon";
+              wantedBy = [ "multi-user.target" ];
+              serviceConfig = {
+                Type = "forking";
+                Restart = "always";
+                PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
+                ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
+                ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
+              };
+            };
+          };
+        }
 
+        # X11
+        (lib.mkIf nvidiaEnabled (
+          lib.mkMerge [
             {
-              assertion = cfg.dynamicBoost.enable -> lib.versionAtLeast cfg.package.version "510.39.01";
-              message = "NVIDIA's Dynamic Boost feature only exists on versions >= 510.39.01";
-            }
+              assertions = [
+                {
+                  assertion = cfg.powerManagement.enable -> lib.versionAtLeast cfg.package.version "430.09";
+                  message = "Required files for driver based power management only exist on versions >= 430.09.";
+                }
+
+                {
+                  assertion = cfg.gsp.enable -> (cfg.package ? firmware);
+                  message = "This version of NVIDIA driver does not provide a GSP firmware.";
+                }
+
+                {
+                  assertion = useOpenModules -> (cfg.package ? open);
+                  message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver.";
+                }
+
+                {
+                  assertion = useOpenModules -> cfg.gsp.enable;
+                  message = "The GSP cannot be disabled when using the opensource kernel driver.";
+                }
+
+                {
+                  assertion = cfg.dynamicBoost.enable -> lib.versionAtLeast cfg.package.version "510.39.01";
+                  message = "NVIDIA's Dynamic Boost feature only exists on versions >= 510.39.01";
+                }
+
+                {
+                  assertion =
+                    cfg.powerManagement.kernelSuspendNotifier
+                    -> (useOpenModules && lib.versionAtLeast cfg.package.version "595");
+                  message = "NVIDIA driver support for kernel suspend notifiers requires NVIDIA driver version 595 or newer, and the open source kernel modules.";
+                }
+
+                {
+                  assertion =
+                    removeAttrs cfg.moduleParams [
+                      "nvidia"
+                      "nvidia-drm"
+                      "nvidia-modeset"
+                      "nvidia-uvm"
+                    ] == { };
+                  message = "You can only use `hardware.nvidia.moduleParams` to set parameters for the kernel modules of NVIDIA drivers.";
+                }
+              ];
 
-            {
-              assertion =
-                cfg.powerManagement.kernelSuspendNotifier
-                -> (useOpenModules && lib.versionAtLeast cfg.package.version "595");
-              message = "NVIDIA driver support for kernel suspend notifiers requires NVIDIA driver version 595 or newer, and the open source kernel modules.";
-            }
+              environment.etc = {
+                "nvidia/nvidia-application-profiles-rc" = lib.mkIf cfg.package.useProfiles {
+                  source = "${cfg.package.bin}/share/nvidia/nvidia-application-profiles-rc";
+                };
 
-            {
-              assertion =
-                removeAttrs cfg.moduleParams [
-                  "nvidia"
-                  "nvidia-drm"
-                  "nvidia-modeset"
-                  "nvidia-uvm"
-                ] == { };
-              message = "You can only use `hardware.nvidia.moduleParams` to set parameters for the kernel modules of NVIDIA drivers.";
-            }
-          ];
+                # 'cfg.package' installs it's files to /run/opengl-driver/...
+                "egl/egl_external_platform.d".source = "/run/opengl-driver/share/egl/egl_external_platform.d/";
+              };
 
-          # If Optimus/PRIME is enabled, we:
-          # - Specify the configured NVIDIA GPU bus ID in the Device section for the
-          #   "nvidia" driver.
-          # - Add the AllowEmptyInitialConfiguration option to the Screen section for the
-          #   "nvidia" driver, in order to allow the X server to start without any outputs.
-          # - Add a separate Device section for the Intel GPU, using the "modesetting"
-          #   driver and with the configured BusID.
-          # - OR add a separate Device section for the AMD APU, using the "amdgpu"
-          #   driver and with the configures BusID.
-          # - Reference that Device section from the ServerLayout section as an inactive
-          #   device.
-          # - Configure the display manager to run specific `xrandr` commands which will
-          #   configure/enable displays connected to the Intel iGPU / AMD APU.
-
-          services.xserver.drivers =
-            lib.optional primeEnabled {
-              name = igpuDriver;
-              display = offloadCfg.enable;
-              modules = lib.optional (igpuDriver == "amdgpu") pkgs.xf86-video-amdgpu;
-              deviceSection = ''
-                BusID "${igpuBusId}"
-              ''
-              + lib.optionalString (syncCfg.enable && igpuDriver != "amdgpu") ''
-                Option "AccelMethod" "none"
-              '';
+              hardware.graphics.extraPackages = lib.optional cfg.videoAcceleration pkgs.nvidia-vaapi-driver;
+
+              environment.systemPackages = lib.optional cfg.nvidiaSettings cfg.package.settings;
+
+              systemd.packages = lib.optional (
+                cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier
+              ) cfg.package.out;
+
+              systemd.services =
+                let
+                  nvidiaService = state: {
+                    description = "NVIDIA system ${state} actions";
+                    path = [ pkgs.kbd ];
+                    serviceConfig = {
+                      Type = "oneshot";
+                      ExecStart = "${cfg.package.out}/bin/nvidia-sleep.sh '${state}'";
+                    };
+                    before = [ "systemd-${state}.service" ];
+                    requiredBy = [ "systemd-${state}.service" ];
+                  };
+                in
+                lib.mkMerge [
+                  (lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier) {
+                    nvidia-suspend = nvidiaService "suspend";
+                    nvidia-hibernate = nvidiaService "hibernate";
+                    nvidia-resume = (nvidiaService "resume") // {
+                      before = [ ];
+                      after = [
+                        "systemd-suspend.service"
+                        "systemd-hibernate.service"
+                      ];
+                      requiredBy = [
+                        "systemd-suspend.service"
+                        "systemd-hibernate.service"
+                      ];
+                    };
+                  })
+                  (lib.mkIf cfg.dynamicBoost.enable {
+                    "nvidia-powerd" = {
+                      description = "nvidia-powerd service";
+                      path = [
+                        pkgs.util-linux # nvidia-powerd wants lscpu
+                      ];
+                      wantedBy = [ "multi-user.target" ];
+                      serviceConfig = {
+                        Type = "dbus";
+                        BusName = "nvidia.powerd.server";
+                        ExecStart = "${cfg.package.bin}/bin/nvidia-powerd";
+                      };
+                    };
+                  })
+                ];
+
+              services.acpid.enable = true;
+
+              services.dbus.packages = lib.optional cfg.dynamicBoost.enable cfg.package.bin;
+
+              hardware.firmware = lib.optional cfg.gsp.enable cfg.package.firmware;
+
+              hardware.nvidia.moduleParams = lib.mkMerge (
+                lib.optional (cfg.modesetting.enable && lib.versionOlder cfg.package.version "595") {
+                  nvidia-drm.modeset = 1;
+                }
+                ++ lib.optional (
+                  cfg.modesetting.enable
+                  && lib.versionAtLeast cfg.package.version "545"
+                  && lib.versionOlder cfg.package.version "570"
+                ) { nvidia-drm.fbdev = 1; }
+                ++ lib.optional cfg.powerManagement.enable (
+                  if cfg.powerManagement.kernelSuspendNotifier then
+                    { nvidia.NVreg_UseKernelSuspendNotifiers = 1; }
+                  else
+                    { nvidia.NVreg_PreserveVideoMemoryAllocations = 1; }
+                )
+                ++ lib.optional (
+                  useOpenModules
+                  && lib.versionAtLeast cfg.package.version "515.43.04"
+                  && lib.versionOlder cfg.package.version "545.23.06"
+                ) { nvidia.NVreg_OpenRmEnableUnsupportedGpus = 1; }
+                ++ lib.optional cfg.powerManagement.finegrained { nvidia.NVreg_DynamicPowerManagement = 2; }
+              );
+
+              boot = {
+                kernelParams = lib.optional (
+                  config.boot.kernelPackages.kernel.kernelAtLeast "6.2" && !ibtSupport
+                ) "ibt=off";
+
+                extraModprobeConfig =
+                  let
+                    mergeParams = lib.concatMapAttrsStringSep " " (k: v: "${k}=${toString v}");
+                    genModprobeLine = module: params: "options ${module} ${mergeParams params}";
+                  in
+                  lib.concatMapAttrsStringSep "\n" genModprobeLine cfg.moduleParams;
+              };
+              services.udev.extraRules = lib.optionalString cfg.powerManagement.finegrained (
+                lib.optionalString (config.boot.kernelPackages.kernel.kernelOlder "5.5") ''
+                  # Remove NVIDIA USB xHCI Host Controller devices, if present
+                  ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{remove}="1"
+
+                  # Remove NVIDIA USB Type-C UCSI devices, if present
+                  ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{remove}="1"
+
+                  # Remove NVIDIA Audio devices, if present
+                  ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
+                ''
+                + ''
+                  # Enable runtime PM for NVIDIA VGA/3D controller devices on driver bind
+                  ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="auto"
+
+                  # Disable runtime PM for NVIDIA VGA/3D controller devices on driver unbind
+                  ACTION=="unbind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="on"
+                ''
+              );
             }
-            ++ lib.singleton {
-              name = "nvidia";
-              modules = [ cfg.package.bin ];
-              display = !offloadCfg.enable;
-              deviceSection = ''
-                Option "SidebandSocketPath" "/run/nvidia-xdriver/"
-              ''
-              + lib.optionalString primeEnabled ''
-                BusID "${pCfg.nvidiaBusId}"
-              ''
-              + lib.optionalString pCfg.allowExternalGpu ''
-                Option "AllowExternalGpus"
-              '';
-              screenSection = ''
-                Option "RandRRotation" "on"
-              ''
-              + lib.optionalString syncCfg.enable ''
-                Option "AllowEmptyInitialConfiguration"
-              ''
-              + lib.optionalString cfg.forceFullCompositionPipeline ''
-                Option         "metamodes" "nvidia-auto-select +0+0 {ForceFullCompositionPipeline=On}"
-                Option         "AllowIndirectGLXProtocol" "off"
-                Option         "TripleBuffer" "on"
-              '';
-            };
 
-          services.xserver.serverLayoutSection =
-            lib.optionalString syncCfg.enable ''
-              Inactive "Device-${igpuDriver}[0]"
-            ''
-            + lib.optionalString reverseSyncCfg.enable ''
-              Inactive "Device-nvidia[0]"
-            ''
-            + lib.optionalString offloadCfg.enable ''
-              Option "AllowNVIDIAGPUScreens"
-            '';
-
-          services.xserver.displayManager.setupCommands =
-            let
-              gpuProviderName =
-                if igpuDriver == "amdgpu" then
-                  # find the name of the provider if amdgpu
-                  "`${lib.getExe pkgs.xrandr} --listproviders | ${lib.getExe pkgs.gnugrep} -i AMD | ${lib.getExe pkgs.gnused} -n 's/^.*name://p'`"
-                else
-                  igpuDriver;
-              providerCmdParams =
-                if syncCfg.enable then "\"${gpuProviderName}\" NVIDIA-0" else "NVIDIA-G0 \"${gpuProviderName}\"";
-            in
-            lib.optionalString
-              (syncCfg.enable || (reverseSyncCfg.enable && reverseSyncCfg.setupCommands.enable))
-              ''
-                # Added by nvidia configuration module for Optimus/PRIME.
-                ${lib.getExe pkgs.xrandr} --setprovideroutputsource ${providerCmdParams}
-                ${lib.getExe pkgs.xrandr} --auto
-              '';
-
-          environment.etc = {
-            "nvidia/nvidia-application-profiles-rc" = lib.mkIf cfg.package.useProfiles {
-              source = "${cfg.package.bin}/share/nvidia/nvidia-application-profiles-rc";
-            };
-
-            # 'cfg.package' installs it's files to /run/opengl-driver/...
-            "egl/egl_external_platform.d".source = "/run/opengl-driver/share/egl/egl_external_platform.d/";
-          };
+            (lib.mkIf config.services.xserver.enable {
+              assertions = [
+                {
+                  assertion = primeEnabled -> pCfg.intelBusId == "" || pCfg.amdgpuBusId == "";
+                  message = "You cannot configure both an Intel iGPU and an AMD APU. Pick the one corresponding to your processor.";
+                }
+
+                {
+                  assertion = offloadCfg.enableOffloadCmd -> offloadCfg.enable || reverseSyncCfg.enable;
+                  message = "Offload command requires offloading or reverse prime sync to be enabled.";
+                }
+
+                {
+                  assertion =
+                    primeEnabled -> pCfg.nvidiaBusId != "" && (pCfg.intelBusId != "" || pCfg.amdgpuBusId != "");
+                  message = "When NVIDIA PRIME is enabled, the GPU bus IDs must be configured.";
+                }
+
+                {
+                  assertion = offloadCfg.enable -> lib.versionAtLeast cfg.package.version "435.21";
+                  message = "NVIDIA PRIME render offload is currently only supported on versions >= 435.21.";
+                }
+
+                {
+                  assertion =
+                    (reverseSyncCfg.enable && pCfg.amdgpuBusId != "") -> lib.versionAtLeast cfg.package.version "470.0";
+                  message = "NVIDIA PRIME render offload for AMD APUs is currently only supported on versions >= 470 beta.";
+                }
+
+                {
+                  assertion = !(syncCfg.enable && offloadCfg.enable);
+                  message = "PRIME Sync and Offload cannot be both enabled";
+                }
+
+                {
+                  assertion = !(syncCfg.enable && reverseSyncCfg.enable);
+                  message = "PRIME Sync and PRIME Reverse Sync cannot be both enabled";
+                }
+
+                {
+                  assertion = !(syncCfg.enable && cfg.powerManagement.finegrained);
+                  message = "Sync precludes powering down the NVIDIA GPU.";
+                }
+
+                {
+                  assertion = cfg.powerManagement.finegrained -> offloadCfg.enable;
+                  message = "Fine-grained power management requires offload to be enabled.";
+                }
+              ];
 
-          hardware.graphics.extraPackages = lib.optional cfg.videoAcceleration pkgs.nvidia-vaapi-driver;
-
-          environment.systemPackages =
-            lib.optional cfg.nvidiaSettings cfg.package.settings
-            ++ lib.optional cfg.nvidiaPersistenced cfg.package.persistenced
-            ++ lib.optional offloadCfg.enableOffloadCmd (
-              pkgs.writeShellScriptBin cfg.prime.offload.offloadCmdMainProgram ''
-                export __NV_PRIME_RENDER_OFFLOAD=1
-                export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
-                export __GLX_VENDOR_LIBRARY_NAME=nvidia
-                export __VK_LAYER_NV_optimus=NVIDIA_only
-                exec "$@"
-              ''
-            );
-
-          systemd.packages = lib.optional (
-            cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier
-          ) cfg.package.out;
-
-          systemd.services =
-            let
-              nvidiaService = state: {
-                description = "NVIDIA system ${state} actions";
-                path = [ pkgs.kbd ];
-                serviceConfig = {
-                  Type = "oneshot";
-                  ExecStart = "${cfg.package.out}/bin/nvidia-sleep.sh '${state}'";
-                };
-                before = [ "systemd-${state}.service" ];
-                requiredBy = [ "systemd-${state}.service" ];
-              };
-            in
-            lib.mkMerge [
-              (lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier) {
-                nvidia-suspend = nvidiaService "suspend";
-                nvidia-hibernate = nvidiaService "hibernate";
-                nvidia-resume = (nvidiaService "resume") // {
-                  before = [ ];
-                  after = [
-                    "systemd-suspend.service"
-                    "systemd-hibernate.service"
-                  ];
-                  requiredBy = [
-                    "systemd-suspend.service"
-                    "systemd-hibernate.service"
-                  ];
-                };
-              })
-              (lib.mkIf cfg.nvidiaPersistenced {
-                "nvidia-persistenced" = {
-                  description = "NVIDIA Persistence Daemon";
-                  wantedBy = [ "multi-user.target" ];
-                  serviceConfig = {
-                    Type = "forking";
-                    Restart = "always";
-                    PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
-                    ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
-                  };
-                };
-              })
-              (lib.mkIf cfg.dynamicBoost.enable {
-                "nvidia-powerd" = {
-                  description = "nvidia-powerd service";
-                  path = [
-                    pkgs.util-linux # nvidia-powerd wants lscpu
-                  ];
-                  wantedBy = [ "multi-user.target" ];
-                  serviceConfig = {
-                    Type = "dbus";
-                    BusName = "nvidia.powerd.server";
-                    ExecStart = "${cfg.package.bin}/bin/nvidia-powerd";
-                  };
+              # If Optimus/PRIME is enabled, we:
+              # - Specify the configured NVIDIA GPU bus ID in the Device section for the
+              #   "nvidia" driver.
+              # - Add the AllowEmptyInitialConfiguration option to the Screen section for the
+              #   "nvidia" driver, in order to allow the X server to start without any outputs.
+              # - Add a separate Device section for the Intel GPU, using the "modesetting"
+              #   driver and with the configured BusID.
+              # - OR add a separate Device section for the AMD APU, using the "amdgpu"
+              #   driver and with the configures BusID.
+              # - Reference that Device section from the ServerLayout section as an inactive
+              #   device.
+              # - Configure the display manager to run specific `xrandr` commands which will
+              #   configure/enable displays connected to the Intel iGPU / AMD APU.
+
+              services.xserver.drivers =
+                lib.optional primeEnabled {
+                  name = igpuDriver;
+                  display = offloadCfg.enable;
+                  modules = lib.optional (igpuDriver == "amdgpu") pkgs.xf86-video-amdgpu;
+                  deviceSection = ''
+                    BusID "${igpuBusId}"
+                  ''
+                  + lib.optionalString (syncCfg.enable && igpuDriver != "amdgpu") ''
+                    Option "AccelMethod" "none"
+                  '';
+                }
+                ++ lib.singleton {
+                  name = "nvidia";
+                  modules = [ cfg.package.bin ];
+                  display = !offloadCfg.enable;
+                  deviceSection = ''
+                    Option "SidebandSocketPath" "/run/nvidia-xdriver/"
+                  ''
+                  + lib.optionalString primeEnabled ''
+                    BusID "${pCfg.nvidiaBusId}"
+                  ''
+                  + lib.optionalString pCfg.allowExternalGpu ''
+                    Option "AllowExternalGpus"
+                  '';
+                  screenSection = ''
+                    Option "RandRRotation" "on"
+                  ''
+                  + lib.optionalString syncCfg.enable ''
+                    Option "AllowEmptyInitialConfiguration"
+                  ''
+                  + lib.optionalString cfg.forceFullCompositionPipeline ''
+                    Option         "metamodes" "nvidia-auto-select +0+0 {ForceFullCompositionPipeline=On}"
+                    Option         "AllowIndirectGLXProtocol" "off"
+                    Option         "TripleBuffer" "on"
+                  '';
                 };
-              })
-            ];
-
-          services.acpid.enable = true;
-
-          services.dbus.packages = lib.optional cfg.dynamicBoost.enable cfg.package.bin;
 
-          hardware.firmware = lib.optional cfg.gsp.enable cfg.package.firmware;
+              services.xserver.serverLayoutSection =
+                lib.optionalString syncCfg.enable ''
+                  Inactive "Device-${igpuDriver}[0]"
+                ''
+                + lib.optionalString reverseSyncCfg.enable ''
+                  Inactive "Device-nvidia[0]"
+                ''
+                + lib.optionalString offloadCfg.enable ''
+                  Option "AllowNVIDIAGPUScreens"
+                '';
+
+              services.xserver.displayManager.setupCommands =
+                let
+                  gpuProviderName =
+                    if igpuDriver == "amdgpu" then
+                      # find the name of the provider if amdgpu
+                      "`${lib.getExe pkgs.xrandr} --listproviders | ${lib.getExe pkgs.gnugrep} -i AMD | ${lib.getExe pkgs.gnused} -n 's/^.*name://p'`"
+                    else
+                      igpuDriver;
+                  providerCmdParams =
+                    if syncCfg.enable then "\"${gpuProviderName}\" NVIDIA-0" else "NVIDIA-G0 \"${gpuProviderName}\"";
+                in
+                lib.optionalString
+                  (syncCfg.enable || (reverseSyncCfg.enable && reverseSyncCfg.setupCommands.enable))
+                  ''
+                    # Added by nvidia configuration module for Optimus/PRIME.
+                    ${lib.getExe pkgs.xrandr} --setprovideroutputsource ${providerCmdParams}
+                    ${lib.getExe pkgs.xrandr} --auto
+                  '';
 
-          systemd.tmpfiles.rules = [
-            # Remove the following log message:
-            #    (WW) NVIDIA: Failed to bind sideband socket to
-            #    (WW) NVIDIA:     '/var/run/nvidia-xdriver-b4f69129' Permission denied
-            #
-            # https://bbs.archlinux.org/viewtopic.php?pid=1909115#p1909115
-            "d /run/nvidia-xdriver 0770 root users"
+              environment.systemPackages = lib.optional offloadCfg.enableOffloadCmd (
+                pkgs.writeShellScriptBin cfg.prime.offload.offloadCmdMainProgram ''
+                  export __NV_PRIME_RENDER_OFFLOAD=1
+                  export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
+                  export __GLX_VENDOR_LIBRARY_NAME=nvidia
+                  export __VK_LAYER_NV_optimus=NVIDIA_only
+                  exec "$@"
+                ''
+              );
+
+              systemd.tmpfiles.rules = [
+                # Remove the following log message:
+                #    (WW) NVIDIA: Failed to bind sideband socket to
+                #    (WW) NVIDIA:     '/var/run/nvidia-xdriver-b4f69129' Permission denied
+                #
+                # https://bbs.archlinux.org/viewtopic.php?pid=1909115#p1909115
+                "d /run/nvidia-xdriver 0770 root users"
+              ];
+            })
           ]
-          ++
-            lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
-              "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
-
-          hardware.nvidia.moduleParams = lib.mkMerge (
-            lib.optional (cfg.modesetting.enable && lib.versionOlder cfg.package.version "595") {
-              nvidia-drm.modeset = 1;
-            }
-            ++ lib.optional (
-              cfg.modesetting.enable
-              && lib.versionAtLeast cfg.package.version "545"
-              && lib.versionOlder cfg.package.version "570"
-            ) { nvidia-drm.fbdev = 1; }
-            ++ lib.optional cfg.powerManagement.enable (
-              if cfg.powerManagement.kernelSuspendNotifier then
-                { nvidia.NVreg_UseKernelSuspendNotifiers = 1; }
-              else
-                { nvidia.NVreg_PreserveVideoMemoryAllocations = 1; }
-            )
-            ++ lib.optional (
-              useOpenModules
-              && lib.versionAtLeast cfg.package.version "515.43.04"
-              && lib.versionOlder cfg.package.version "545.23.06"
-            ) { nvidia.NVreg_OpenRmEnableUnsupportedGpus = 1; }
-            ++ lib.optional cfg.powerManagement.finegrained { nvidia.NVreg_DynamicPowerManagement = 2; }
-          );
-
-          boot = {
-            extraModulePackages = if useOpenModules then [ cfg.package.open ] else [ cfg.package.mod ];
+        ))
 
-            kernelParams = lib.optional (
-              config.boot.kernelPackages.kernel.kernelAtLeast "6.2" && !ibtSupport
-            ) "ibt=off";
-
-            extraModprobeConfig =
-              let
-                mergeParams = lib.concatMapAttrsStringSep " " (k: v: "${k}=${toString v}");
-                genModprobeLine = module: params: "options ${module} ${mergeParams params}";
-              in
-              lib.concatMapAttrsStringSep "\n" genModprobeLine cfg.moduleParams;
-          };
-          services.udev.extraRules = lib.optionalString cfg.powerManagement.finegrained (
-            lib.optionalString (lib.versionOlder config.boot.kernelPackages.kernel.version "5.5") ''
-              # Remove NVIDIA USB xHCI Host Controller devices, if present
-              ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{remove}="1"
-
-              # Remove NVIDIA USB Type-C UCSI devices, if present
-              ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{remove}="1"
-
-              # Remove NVIDIA Audio devices, if present
-              ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
-            ''
-            + ''
-              # Enable runtime PM for NVIDIA VGA/3D controller devices on driver bind
-              ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="auto"
-
-              # Disable runtime PM for NVIDIA VGA/3D controller devices on driver unbind
-              ACTION=="unbind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="on"
-            ''
-          );
-        })
         # Data Center
-        (lib.mkIf (cfg.datacenter.enable) {
-          boot.extraModulePackages = if useOpenModules then [ cfg.package.open ] else [ cfg.package.mod ];
-
-          systemd = {
-            tmpfiles.rules =
-              lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
-                "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
-
-            services = lib.mkMerge [
-              {
-                nvidia-fabricmanager = {
-                  enable = true;
-                  description = "Start NVIDIA NVLink Management";
-                  wantedBy = [ "multi-user.target" ];
-                  unitConfig.After = [ "network-online.target" ];
-                  unitConfig.Requires = [ "network-online.target" ];
-                  serviceConfig = {
-                    Type = "forking";
-                    TimeoutStartSec = 240;
-                    ExecStart =
-                      let
-                        # Since these rely on the `cfg.package.fabricmanager` derivation, they're
-                        # unsuitable to be mentioned in the configuration defaults, but they _can_
-                        # be overridden in `cfg.datacenter.settings` if needed.
-                        fabricManagerConfDefaults = {
-                          TOPOLOGY_FILE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
-                          DATABASE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
-                        };
-                        nv-fab-conf = settingsFormat.generate "fabricmanager.conf" (
-                          fabricManagerConfDefaults // cfg.datacenter.settings
-                        );
-                      in
-                      "${lib.getExe cfg.package.fabricmanager} -c ${nv-fab-conf}";
-                    LimitCORE = "infinity";
-                  };
-                };
-              }
-              (lib.mkIf cfg.nvidiaPersistenced {
-                "nvidia-persistenced" = {
-                  description = "NVIDIA Persistence Daemon";
-                  wantedBy = [ "multi-user.target" ];
-                  serviceConfig = {
-                    Type = "forking";
-                    Restart = "always";
-                    PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
-                    ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
+        (lib.mkIf cfg.datacenter.enable {
+          systemd.services.nvidia-fabricmanager = {
+            description = "Start NVIDIA NVLink Management";
+            wantedBy = [ "multi-user.target" ];
+            unitConfig.After = [ "network-online.target" ];
+            unitConfig.Requires = [ "network-online.target" ];
+            serviceConfig = {
+              Type = "forking";
+              TimeoutStartSec = 240;
+              ExecStart =
+                let
+                  # Since these rely on the `cfg.package.fabricmanager` derivation, they're
+                  # unsuitable to be mentioned in the configuration defaults, but they _can_
+                  # be overridden in `cfg.datacenter.settings` if needed.
+                  fabricManagerConfDefaults = {
+                    TOPOLOGY_FILE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
+                    DATABASE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
                   };
-                };
-              })
-            ];
+                  nv-fab-conf = settingsFormat.generate "fabricmanager.conf" (
+                    fabricManagerConfDefaults // cfg.datacenter.settings
+                  );
+                in
+                "${lib.getExe cfg.package.fabricmanager} -c ${nv-fab-conf}";
+              LimitCORE = "infinity";
+            };
           };
 
-          environment.systemPackages =
-            lib.optional cfg.datacenter.enable cfg.package.fabricmanager
-            ++ lib.optional cfg.nvidiaPersistenced cfg.package.persistenced;
+          environment.systemPackages = [ cfg.package.fabricmanager ];
         })
       ]
     );
