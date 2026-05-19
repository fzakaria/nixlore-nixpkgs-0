From: "blaobla" <trilobitahalo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/hysteria: init
Date: Tue, 19 May 2026 09:07:20 +0000
Message-ID: <521877.patch.efb629e8c16d@nixpkgs.nixlore.dev>
In-Reply-To: <521877@nixpkgs.nixlore.dev>
References: <521877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521877/commits/efb629e8c16dbac23a9b2294c1bbfabf210da215
X-GitHub-Login: blaobla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/hysteria.nix  | 108 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 nixos/modules/services/networking/hysteria.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be911cc71db1..692f807b161e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3647,6 +3647,12 @@
     githubId = 5700358;
     name = "Thomas Blank";
   };
+  blaobla = {
+    email = "trilobitahalo@gmail.com";
+    github = "blaobla";
+    githubId = 35721724;
+    name = "Yang Kong";
+  };
   bleetube = {
     email = "git@blee.tube";
     matrix = "@blee:satstack.cloud";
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
index 000000000000..08ae6874b70a
--- /dev/null
+++ b/nixos/modules/services/networking/hysteria.nix
@@ -0,0 +1,108 @@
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
+  meta = with lib.maintainers; {
+    maintainers = [ blaobla ];
+  };
+
+  options = {
+    services.hysteria = with lib; {
+      enable = mkEnableOption "Hysteria proxy service";
+
+      package = mkPackageOption pkgs "hysteria" { };
+
+      configFile = mkOption {
+        type = types.path;
+        default = "./configs/hysteria.yaml";
+        description = "Path to your Hysteria YAML configuration file.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 443;
+        description = "Allow cliets to connect your hysteria server port";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Firewall rules for Hysteria.";
+      };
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
+        StateDirectoryMode = "0750";
+
+        ExecStart = [
+          ""
+          "${lib.getExe cfg.package} server -c ${cfg.configFile}"
+        ];
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # 安全加固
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
+    boot.kernel.sysctl = {
+      "net.ipv4.tcp_congestion_control" = "bbr";
+      "net.core.default_qdisc" = "fq";
+
+      "net.ipv4.tcp_rmem" = "4096 131072 1048576";
+      "net.ipv4.tcp_wmem" = "4096 65536 1048576";
+      "net.ipv4.tcp_mem" = "262144 524288 786432";
+
+      "net.ipv4.tcp_fin_timeout" = "30";
+      "net.ipv4.tcp_tw_reuse" = "1";
+      "net.ipv4.tcp_fastopen" = "1";
+      "net.ipv4.tcp_slow_start_after_idle" = "0";
+
+      "net.core.somaxconn" = "1024";
+      "net.core.netdev_max_backlog" = "1024";
+
+      "net.mptcp.enabled" = "0"; # 单核单内存，不开多路径
+    };
+
+  };
+}
