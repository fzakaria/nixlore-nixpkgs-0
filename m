From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/modules: init 0wm service
Date: Tue, 24 Nov 2026 11:32:30 +0000
Message-ID: <592528.patch.b0ada7608ced@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528/commits/b0ada7608ced9eb1c00497b41479141797b4778e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated and adapted from:
https://github.com/ngi-nix/ngipkgs/blob/e743e792ea/projects/0WM/services/0wm-server/module.nix
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/networking/0wm.nix | 103 ++++++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/networking/0wm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..3ed6d9b1055f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1183,6 +1183,7 @@
   ./services/network-filesystems/webdav-server-rs.nix
   ./services/network-filesystems/webdav.nix
   ./services/network-filesystems/yandex-disk.nix
+  ./services/networking/0wm.nix
   ./services/networking/3proxy.nix
   ./services/networking/acme-dns.nix
   ./services/networking/adguardhome.nix
diff --git a/nixos/modules/services/networking/0wm.nix b/nixos/modules/services/networking/0wm.nix
new file mode 100644
index 000000000000..cb0fcd2c00e9
--- /dev/null
+++ b/nixos/modules/services/networking/0wm.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkOption
+    types
+    ;
+
+  cfg = config.services.zwm-server;
+  settingsFormat = pkgs.formats.json { };
+  configFile = settingsFormat.generate "config.json" cfg.settings;
+
+  stateDir = "/var/lib/0wm";
+in
+{
+  options.services.zwm-server = {
+    enable = lib.mkEnableOption "0wm-server";
+    package = lib.mkPackageOption pkgs "_0wm-server" { };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      description = ''
+        Whether to open the `port` specified in `settings` in the firewall.
+      '';
+      default = false;
+      example = true;
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          interface = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = "0WM server address";
+          };
+          port = mkOption {
+            type = types.port;
+            default = 8000;
+            description = "0WM server port";
+          };
+          aps = mkOption {
+            type = with types; listOf str;
+            default = [ ];
+            description = "0WM access point addresses";
+            example = [
+              "http://ap.local"
+              "http://127.0.0.1:8003"
+            ];
+          };
+          ssids = mkOption {
+            type = with types; listOf str;
+            default = [ ];
+            description = "WiFi SSIDs";
+          };
+        };
+      };
+      default = { };
+      description = "0WM config settings.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.zwm-server = {
+      description = "0WM Server";
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package}";
+        DynamicUser = true;
+        User = "zwm-server";
+        Group = "zwm-server";
+        Restart = "on-failure";
+        RestartSec = 2;
+        StateDirectory = "0wm";
+        StateDirectoryMode = "0750";
+        RuntimeDirectory = "0wm";
+        RuntimeDirectoryMode = "0750";
+        UMask = "0007";
+      };
+      environment = {
+        ZWM_SPOOL = stateDir;
+        ZWM_SHARE = cfg.package + "/share/0wm";
+      };
+      unitConfig = {
+        StartLimitBurst = 5;
+        StartLimitInterval = 100;
+      };
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      preStart = ''
+        install -m 600 ${configFile} $STATE_DIRECTORY/config
+      '';
+    };
+
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [
+      cfg.settings.port
+    ];
+  };
+}
