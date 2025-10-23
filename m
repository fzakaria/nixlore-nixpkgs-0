From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware: add antec case temperature sensor support
Date: Thu, 23 Oct 2025 04:28:29 +0000
Message-ID: <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
In-Reply-To: <454768@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768/commits/cc7882e92261a5a3efa0b1d1f02cf92556a640cf
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/hardware/antec.nix              | 76 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/hardware/antec.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 0eeed492edb3..5d74998c2d4c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -71,6 +71,8 @@
 
 - [knot-resolver](https://www.knot-resolver.cz/), in version 6. Available as `services.knot-resolver`. A module for knot-resolver 5 was already available as `services.kresd`.
 
+- [antec-flux-pro-display](https://github.com/Reikooters/antec-flux-pro-display) a service to enable support for the Antec Flux Pro Case temperature display. Available as [hardware.antec.enable](#opt-hardware.antec.enable)
+
 - [ImmichFrame](https://immichframe.dev/), display your photos from Immich as a digital photo frame. Available as `services.immichframe`.
 
 - [PdfDing](https://www.pdfding.com/), manage, view and edit your PDFs seamlessly on all your devices wherever you are. Available as [services.pdfding](#opt-services.pdfding.enable).
diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
new file mode 100644
index 000000000000..545f26758efa
--- /dev/null
+++ b/nixos/modules/hardware/antec.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib.modules) mkIf;
+  inherit (lib.meta) getExe;
+  inherit (lib.types) str;
+  inherit (lib.options) mkEnableOption mkOption;
+
+  cfg = config.hardware.antec;
+in
+{
+  meta.maintainers = [ lib.maintainers.kruziikrel13 ];
+
+  options = {
+    hardware.antec = {
+      enable = mkEnableOption "support for Antec Flux Pro GPU and CPU Temperature Sensor.";
+      cpu-device = mkOption {
+        type = str;
+        default = "k10temp";
+        description = "CPU temperature device name";
+      };
+      cpu-temp-type = mkOption {
+        type = str;
+        default = "tctl";
+        description = "CPU temperature sensor label";
+      };
+      gpu-device = mkOption {
+        type = str;
+        default = "amdgpu";
+        description = "GPU temperature device name";
+      };
+      gpu-temp-type = mkOption {
+        type = str;
+        default = "edge";
+        description = "GPU temperature sensor label";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.antec-flux-pro ];
+    services.udev.packages = [ pkgs.antec-flux-pro.udev ];
+    environment.etc."antec-flux-pro-display/config.conf".text = ''
+      cpu_device=${cfg.cpu-device}
+      cpu_temp_type=${cfg.cpu-temp-type}
+      gpu_device=${cfg.gpu-device}
+      gpu_temp_type=${cfg.gpu-temp-type}
+      update_interval=1000
+    '';
+
+    systemd.services.antec-flux-pro-display = {
+      unitConfig = {
+        Description = "Service for monitoring and displaying Antec Flux Pro case temperature sensors.";
+        StartLimitIntervalSec = "0";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = getExe pkgs.antec-flux-pro;
+        Restart = "always";
+        RestartSec = "5";
+        ProtectSystem = "strict";
+        ProtectHome = "true";
+        PrivateTmp = "true";
+        NoNewPrivileges = "true";
+      };
+
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cb6dbf5b41bd..f073ec13fe14 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
   ./hardware/acpilight.nix
+  ./hardware/antec.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
   ./hardware/apple-touchbar.nix
