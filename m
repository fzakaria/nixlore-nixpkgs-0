From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: consolidate hardware.nvidiaOptimus into hardware.nvidia
Date: Tue, 01 Sep 2026 18:03:32 +0000
Message-ID: <558870.patch.a9c1fcee564d@nixpkgs.nixlore.dev>
In-Reply-To: <558870@nixpkgs.nixlore.dev>
References: <558870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558870/commits/a9c1fcee564df081577eb9d66cf307a1aa308838
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix       | 39 ++++++++++++++
 nixos/modules/module-list.nix                 |  1 -
 .../services/hardware/nvidia-optimus.nix      | 51 -------------------
 3 files changed, 39 insertions(+), 52 deletions(-)
 delete mode 100644 nixos/modules/services/hardware/nvidia-optimus.nix

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 248f45584e9b..b2d5471be678 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -24,6 +24,13 @@ let
   settingsFormat = pkgs.formats.keyValue { };
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "hardware" "nvidiaOptimus" "disable" ]
+      [ "hardware" "nvidia" "disable" ]
+    )
+  ];
+
   options = {
     hardware.nvidia = {
       enabled = lib.mkOption {
@@ -33,6 +40,10 @@ in
         defaultText = lib.literalMD "`true` if NVIDIA support is enabled";
         description = "True if NVIDIA support is enabled";
       };
+      disable = lib.mkEnableOption ''
+        Disable the NVIDIA GPU completely by blacklisting drivers and power-gating PCI devices.
+        This is useful for saving power or running a secondary profile/specialisation without NVIDIA drivers.
+      '';
       datacenter.enable = lib.mkEnableOption ''
         Data Center drivers for NVIDIA cards on a NVLink topology
       '';
@@ -407,6 +418,10 @@ in
         # Common
         {
           assertions = [
+            {
+              assertion = cfg.disable -> !cfg.enabled;
+              message = "You cannot enable NVIDIA video drivers in `services.xserver.videoDrivers` while `hardware.nvidia.disable` is true.";
+            }
             {
               assertion = !(nvidiaEnabled && cfg.datacenter.enable);
               message = "You cannot configure both X11 and Data Center drivers at the same time.";
@@ -512,6 +527,30 @@ in
           environment.systemPackages = [ nvidia_x11.bin ];
         }
 
+        # Disable NVIDIA
+        (lib.mkIf cfg.disable {
+          boot.blacklistedKernelModules = [
+            "nouveau"
+            "nvidia"
+            "nvidiafb"
+            "nvidia-drm"
+            "nvidia-uvm"
+            "nvidia-modeset"
+          ];
+
+          # Ensures NVIDIA powers down completely to
+          # avoid it bypassing simple 'blacklist' rule
+          services.udev.extraRules = ''
+            # Remove NVIDIA Audio devices
+            ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
+            # Remove NVIDIA USB xHCI / Type-C devices
+            ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{power/control}="auto", ATTR{remove}="1"
+            ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{power/control}="auto", ATTR{remove}="1"
+            # Remove NVIDIA VGA/3D controller devices
+            ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", ATTR{power/control}="auto", ATTR{remove}="1"
+          '';
+        })
+
         # X11
         (lib.mkIf nvidiaEnabled {
           assertions = [
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79d0b3c8ffd1..b842b78d38df 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -716,7 +716,6 @@
   ./services/hardware/logiops.nix
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
-  ./services/hardware/nvidia-optimus.nix
   ./services/hardware/openrgb.nix
   ./services/hardware/pcscd.nix
   ./services/hardware/pdudaemon.nix
diff --git a/nixos/modules/services/hardware/nvidia-optimus.nix b/nixos/modules/services/hardware/nvidia-optimus.nix
deleted file mode 100644
index fff8d2a0ddce..000000000000
--- a/nixos/modules/services/hardware/nvidia-optimus.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ config, lib, ... }:
-
-let
-  kernel = config.boot.kernelPackages;
-in
-
-{
-
-  ###### interface
-
-  options = {
-
-    hardware.nvidiaOptimus.disable = lib.mkOption {
-      default = false;
-      type = lib.types.bool;
-      description = ''
-        Completely disable the NVIDIA graphics card and use the
-        integrated graphics processor instead.
-      '';
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf config.hardware.nvidiaOptimus.disable {
-    boot.blacklistedKernelModules = [
-      "nouveau"
-      "nvidia"
-      "nvidiafb"
-      "nvidia-drm"
-      "nvidia-uvm"
-      "nvidia-modeset"
-    ];
-    boot.kernelModules = [ "bbswitch" ];
-    boot.extraModulePackages = [ kernel.bbswitch ];
-
-    systemd.services.bbswitch = {
-      description = "Disable NVIDIA Card";
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        ExecStart = "${kernel.bbswitch}/bin/discrete_vga_poweroff";
-        ExecStop = "${kernel.bbswitch}/bin/discrete_vga_poweron";
-      };
-      path = [ kernel.bbswitch ];
-    };
-  };
-
-}
