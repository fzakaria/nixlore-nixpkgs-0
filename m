From: "blaobla" <trilobitahalo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hysteria: init
Date: Sun, 31 May 2026 12:16:01 +0000
Message-ID: <526319.patch.ffbbc5de9611@nixpkgs.nixlore.dev>
In-Reply-To: <526319@nixpkgs.nixlore.dev>
References: <526319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526319/commits/ffbbc5de96119a4972c90dddc462718d600dfba4
X-GitHub-Login: blaobla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/hysteria.nix  | 83 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 nixos/modules/services/networking/hysteria.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6995f3ba1ed2..e1f647a7ea3f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1233,6 +1233,7 @@
   ./services/networking/htpdate.nix
   ./services/networking/https-dns-proxy.nix
   ./services/networking/hylafax/default.nix
+  ./services/networking/hysteria.nix
   ./services/networking/i2p.nix
   ./services/networking/i2pd.nix
   ./services/networking/icecream/daemon.nix
diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
new file mode 100644
index 000000000000..4031b3a68e7b
--- /dev/null
+++ b/nixos/modules/services/networking/hysteria.nix
@@ -0,0 +1,83 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.hysteria;
+in
+{
+  meta.maintainers = with lib.maintainers; [ blaobla ];
+
+  options.services.hysteria = {
+    enable = lib.mkEnableOption "Hysteria proxy service";
+
+    package = lib.mkPackageOption pkgs "hysteria" { };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      default = "./configs/hysteria.yaml";
+      description = "Path to your Hysteria YAML configuration file.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 443;
+      description = "Allow cliets to connect your hysteria server port";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Firewall rules for Hysteria.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 443 ];
+      allowedUDPPorts = [ cfg.port ];
+    };
+
+    users.users.hysteria = {
+      isSystemUser = true;
+      group = "hysteria";
+      home = "/var/lib/hysteria";
+      createHome = true;
+    };
+    users.groups.hysteria = { };
+
+    systemd.services.hysteria = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        User = "hysteria";
+        Group = "hysteria";
+        WorkingDirectory = "/var/lib/hysteria";
+        StateDirectory = "hysteria";
+        StateDirectoryMode = "0700";
+
+        ExecStart = [
+          "${lib.getExe cfg.package} server -c ${cfg.configFile}"
+        ];
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        LimitNOFILE = 65536;
+      };
+    };
+
+  };
+}
