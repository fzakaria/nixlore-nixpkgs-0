From: "skelettor" <skelettor@skcloud.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlinkhub: add NixOS module
Date: Fri, 10 Jul 2026 09:12:07 +0000
Message-ID: <540259.patch.dc3c7fa5129e@nixpkgs.nixlore.dev>
In-Reply-To: <540259@nixpkgs.nixlore.dev>
References: <540259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540259/commits/dc3c7fa5129e64fd4501502ba49eed3ab619011e
X-GitHub-Login: skelettor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds services.hardware.openlinkhub with:
- dedicated system user/group
- udev rules (OWNER → GROUP fix for NixOS)
- systemd service with hardened sandbox settings
- preStart seeding of database/web/static from the package store path
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/hardware/openlinkhub.nix | 118 ++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/hardware/openlinkhub.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1b7c62d6b643..ae761c763213 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -695,6 +695,7 @@
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/nvidia-optimus.nix
+  ./services/hardware/openlinkhub.nix
   ./services/hardware/openrgb.nix
   ./services/hardware/pcscd.nix
   ./services/hardware/pdudaemon.nix
diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
new file mode 100644
index 000000000000..3c8f5e1efd90
--- /dev/null
+++ b/nixos/modules/services/hardware/openlinkhub.nix
@@ -0,0 +1,118 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.hardware.openlinkhub;
+
+  udevRulesPkg = pkgs.runCommand "openlinkhub-udev-rules" { } ''
+    install -Dm 644 \
+      ${cfg.package}/etc/udev/rules.d/99-openlinkhub.rules \
+      $out/lib/udev/rules.d/99-openlinkhub.rules
+    substituteInPlace $out/lib/udev/rules.d/99-openlinkhub.rules \
+      --replace-fail 'OWNER="openlinkhub"' 'GROUP="openlinkhub"'
+  '';
+in
+{
+  options.services.hardware.openlinkhub = {
+    enable = lib.mkEnableOption ''
+      OpenLinkHub, an open-source controller daemon for Corsair iCUE LINK
+      hubs, AIOs and other supported HID/USB peripherals.
+
+      The daemon exposes a local web UI on `http://127.0.0.1:27003` by
+      default. Both `listenAddress` and `listenPort` are configurable in
+      `/var/lib/openlinkhub/config.json` via the web UI; if you expose the
+      UI on a non-loopback address, open the corresponding port in
+      `networking.firewall.allowedTCPPorts` yourself.
+
+      All runtime configuration is owned by the daemon and persisted in
+      `/var/lib/openlinkhub/config.json`, which is rewritten whenever
+      settings change in the web UI. No declarative configuration options
+      are provided; edit settings through the UI or by stopping the service
+      and editing the JSON file directly.
+
+      Device presets, LCD images and language files are seeded from the
+      package into `/var/lib/openlinkhub/database/` on first start and are
+      preserved across rebuilds.
+
+      SCUF gamepad emulation requires the `uinput` kernel module, which is
+      normally autoloaded on access via the shipped udev rule. If not, set
+      `boot.kernelModules = [ "uinput" ]`.
+
+      Users who need direct device access outside the daemon (e.g. for
+      debugging) can be added to the `openlinkhub` group
+    '';
+
+    package = lib.mkPackageOption pkgs "openlinkhub" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.openlinkhub = {
+      isSystemUser = true;
+      group = "openlinkhub";
+      description = "OpenLinkHub daemon user";
+    };
+    users.groups.openlinkhub = { };
+
+    services.udev.packages = [ udevRulesPkg ];
+
+    systemd.services.openlinkhub = {
+      description = "OpenLinkHub — Corsair iCUE LINK / AIO / Hub controller";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      wants = [ "dev-usb.device" ];
+
+      preStart = ''
+        ln -sfnT ${cfg.package}/opt/OpenLinkHub/web web
+        ln -sfnT ${cfg.package}/opt/OpenLinkHub/static static
+        mkdir -p database
+        cp -rn --no-preserve=mode,ownership \
+          ${cfg.package}/opt/OpenLinkHub/database/. database/
+        chmod -R u+w database
+      '';
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        WorkingDirectory = "/var/lib/openlinkhub";
+        StateDirectory = "openlinkhub";
+        StateDirectoryMode = "0750";
+        User = "openlinkhub";
+        Group = "openlinkhub";
+        SupplementaryGroups = [ "input" ];
+        Restart = "always";
+        RestartSec = "5s";
+
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        MemoryDenyWriteExecute = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        CapabilityBoundingSet = [ "" ];
+        AmbientCapabilities = [ "" ];
+        DevicePolicy = "closed";
+        DeviceAllow = [
+          "char-hidraw rw"
+          "char-usb_device rw"
+          "/dev/uinput rw"
+        ];
+        UMask = "0027";
+      };
+    };
+  };
+
+  meta.maintainers = [ ];
+}
