From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/3x-ui: init module
Date: Tue, 11 Aug 2026 22:40:14 +0000
Message-ID: <551655.patch.9691f950453e@nixpkgs.nixlore.dev>
In-Reply-To: <551655@nixpkgs.nixlore.dev>
References: <551655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551655/commits/9691f950453ef6e15979b7daefccf248d9d94c0f
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/3x-ui.nix | 129 ++++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 nixos/modules/services/networking/3x-ui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953343df682e..8f4064f97b89 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1145,6 +1145,7 @@
   ./services/network-filesystems/webdav.nix
   ./services/network-filesystems/yandex-disk.nix
   ./services/networking/3proxy.nix
+  ./services/networking/3x-ui.nix
   ./services/networking/acme-dns.nix
   ./services/networking/adguardhome.nix
   ./services/networking/alice-lg.nix
diff --git a/nixos/modules/services/networking/3x-ui.nix b/nixos/modules/services/networking/3x-ui.nix
new file mode 100644
index 000000000000..e6fdab9d1b21
--- /dev/null
+++ b/nixos/modules/services/networking/3x-ui.nix
@@ -0,0 +1,129 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services._3x-ui;
+
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkOption
+    mkIf
+    types
+    ;
+in
+{
+  options.services._3x-ui = {
+    enable = mkEnableOption "3x-ui";
+
+    port = mkOption {
+      description = "Port for control panal, null for self-managed";
+      type = types.nullOr types.port;
+      default = null;
+    };
+
+    openFirewall = mkEnableOption "open firewall ports for 3x-ui";
+
+    dataDir = mkOption {
+      description = "Directory for service data";
+      type = types.path;
+      default = "/var/lib/3x-ui";
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "_3x-ui";
+      description = "User account under which 3x-ui runs";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "_3x-ui";
+      description = "Group under which 3x-ui runs";
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.proxydetox;
+      defaultText = "pkgs._3x-ui";
+      description = "The 3x-ui derivation to use";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (cfg.port != null) || !cfg.openFirewall;
+        message = "Port is unknown for firewall opening";
+      }
+    ];
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir} 0755 _3x-ui _3x-ui -"
+      "d ${cfg.dataDir}/bin 0755 _3x-ui _3x-ui -"
+      "d ${cfg.dataDir}/logs 0755 _3x-ui _3x-ui -"
+    ];
+
+    systemd.services._3x-ui = {
+      description = "3x-ui control panel";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        ln -sf ${getExe pkgs.xray} ${cfg.dataDir}/bin/xray-linux-amd64
+      ''
+      + (
+        if cfg.port != null then
+          ''
+            ${getExe pkgs._3x-ui} setting -port ${toString cfg.port}
+          ''
+        else
+          ""
+      );
+
+      environment = {
+        XUI_DB_FOLDER = cfg.dataDir;
+        XUI_BIN_FOLDER = "${cfg.dataDir}/bin";
+        XUI_LOG_FOLDER = "${cfg.dataDir}/logs";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.user;
+        Restart = "on-failure";
+
+        ExecStart = "${getExe pkgs._3x-ui}";
+
+        AmbientCapabilities = [
+          "CAP_NET_BIND_SERVICE"
+          "CAP_NET_ADMIN"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_NET_BIND_SERVICE"
+          "CAP_NET_ADMIN"
+        ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall && (cfg.port != null)) [ cfg.port ];
+
+    users.users = mkIf (cfg.user == "_3x-ui") {
+      _3x-ui = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "_3x-ui") {
+      _3x-ui = { };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    maxmosk
+  ];
+}
