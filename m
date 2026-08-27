From: "Dobrisan Rares Florin" <rares.dobrisan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/rtl-tcp: init module
Date: Thu, 27 Aug 2026 14:25:55 +0000
Message-ID: <557069.patch.92cda0d07872@nixpkgs.nixlore.dev>
In-Reply-To: <557069@nixpkgs.nixlore.dev>
References: <557069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557069/commits/92cda0d0787299a8664673ab32fa67e89c78e245
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/hardware/rtl-tcp.nix | 59 +++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/services/hardware/rtl-tcp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4587363a2993..b2d397c6f3fb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -726,6 +726,7 @@
   ./services/hardware/rasdaemon.nix
   ./services/hardware/ratbagd.nix
   ./services/hardware/rauc.nix
+  ./services/hardware/rtl-tcp.nix
   ./services/hardware/sane.nix
   ./services/hardware/sane_extra_backends/brscan4.nix
   ./services/hardware/sane_extra_backends/brscan5.nix
diff --git a/nixos/modules/services/hardware/rtl-tcp.nix b/nixos/modules/services/hardware/rtl-tcp.nix
new file mode 100644
index 000000000000..f9b8308f030c
--- /dev/null
+++ b/nixos/modules/services/hardware/rtl-tcp.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.rtl-tcp;
+in
+{
+  options.services.rtl-tcp = {
+    enable = lib.mkEnableOption "RTL-SDR TCP Server";
+
+    package = lib.mkPackageOption pkgs "rtl-sdr" { };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "IP address on which rtl_tcp will listen.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 1234;
+      description = "TCP port on which rtl_tcp will listen.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the specified port in the firewall.";
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "-g" "29" "-b" "16" ];
+      description = "Additional command-line arguments to pass to rtl_tcp.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.rtl-sdr.enable = lib.mkDefault true;
+
+    systemd.services.rtl-tcp = {
+      description = "RTL-SDR TCP Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/rtl_tcp -a ${cfg.listenAddress} -p ${toString cfg.port} ${lib.escapeShellArgs cfg.extraArgs}";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        DynamicUser = true;
+        SupplementaryGroups = [ "plugdev" ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ the-bober ];
+}
