From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yaiiu-immich-proxy: init module
Date: Sun, 01 Feb 2026 17:51:44 +0000
Message-ID: <485983.patch.55c36e5e7ddf@nixpkgs.nixlore.dev>
In-Reply-To: <485983@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983/commits/55c36e5e7ddfdbe395b018ed30ebfd275eb68417
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/yaiiu-immich-proxy.nix  | 108 ++++++++++++++++++
 2 files changed, 109 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/yaiiu-immich-proxy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4539b49f7ba8..71f6759fc0dd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1763,6 +1763,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/yaiiu-immich-proxy.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
diff --git a/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix b/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix
new file mode 100644
index 000000000000..e7e43085fd16
--- /dev/null
+++ b/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix
@@ -0,0 +1,108 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.yaiiu-immich-proxy;
+  inherit (lib)
+    types
+    mkIf
+    mkOption
+    mkEnableOption
+    ;
+in
+{
+  options.services.yaiiu-immich-proxy = {
+    enable = mkEnableOption "YAIIU Immich Proxy";
+    package = lib.mkPackageOption pkgs "yaiiu-immich-proxy" { };
+
+    immichUrl = mkOption {
+      type = types.str;
+      description = "URL of the Immich instance";
+      example = "http://localhost:2283";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 2282;
+      description = "The port that yaiiu-immich-proxy will listen on.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to open the yaiiu-immich-proxy port in the firewall";
+    };
+
+    environment = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (types.either types.str types.int);
+        options = {
+          IMMICH_SERVER_URL = mkOption {
+            type = types.str;
+            default = cfg.immichUrl;
+            defaultText = "\${cfg.immichUrl}";
+            description = "URL of the Immich instance";
+          };
+          LISTEN_ADDR = mkOption {
+            type = types.str;
+            default = ":${toString cfg.port}";
+            defaultText = ":\${toString cfg.port}";
+            description = "The port that yaiiu-immich-proxy will listen on, prepended with a :";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Environment variables to be set for the service. Can use systemd specifiers.
+        Only IMMICH_SERVER_URL and LISTEN_ADDR are used directly by the program, and they're set by the immichUrl and port options.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.yaiiu-immich-proxy = {
+      description = "A proxy server that sits between iOS background upload extension and Immich server. It handles the conversion of raw photo data to the multipart/form-data format required by Immich API.";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = lib.mapAttrs (_: value: toString value) cfg.environment;
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        User = "yaiiu-immich-proxy";
+        Group = "yaiiu-immich-proxy";
+        DynamicUser = true;
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = 3;
+
+        # Hardening
+        CapabilityBoundingSet = [ "" ];
+        NoNewPrivileges = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+  };
+  meta.maintainers = [ lib.maintainers.luNeder ];
+}
