From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] zellij: add service
Date: Thu, 25 Sep 2025 18:33:57 +0000
Message-ID: <446117.patch.e9c83525960f@nixpkgs.nixlore.dev>
In-Reply-To: <446117@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117/commits/e9c83525960f9bab23a3183651b9cb327aeebd07
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copy the service from my dotfiles

the service is working on 2 machines since several weeks
---
 nixos/modules/module-list.nix          |   1 +
 nixos/modules/services/misc/zellij.nix | 120 +++++++++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 nixos/modules/services/misc/zellij.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d981c49c7813..8bfaf7c28363 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1029,6 +1029,7 @@
   ./services/misc/xmrig.nix
   ./services/misc/yarr.nix
   ./services/misc/ytdl-sub.nix
+  ./services/misc/zellij.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
   ./services/monitoring/alerta.nix
diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
new file mode 100644
index 000000000000..a999197c3aa1
--- /dev/null
+++ b/nixos/modules/services/misc/zellij.nix
@@ -0,0 +1,120 @@
+{
+  config,
+  options,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  cfg = config.services.zellij;
+
+in
+{
+  options = {
+    services.zellij = {
+      enable = lib.mkEnableOption "Enable Zellij";
+
+      package = lib.mkPackageOption pkgs "zellij" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          User that will run Zellij
+        '';
+      };
+
+      enableBashIntegration = lib.mkEnableOption "Bash integration";
+      enableFishIntegration = lib.mkEnableOption "Fish integration";
+
+      web = {
+        enable = lib.mkEnableOption "Enable Zellij web";
+
+        openFirewall = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Open port in the firewall.";
+        };
+
+        ip = lib.mkOption {
+          type = lib.types.str;
+          description = ''
+            The ip address to listen on locally for connections
+          '';
+          default = "127.0.0.1";
+          example = "0.0.0.0";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          description = ''
+            The port to listen on locally for connections
+          '';
+          default = 8082;
+        };
+
+        certificate = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          description = ''
+            The path to the SSL certificate (required if not listening on 127.0.0.1)
+
+            Can be generated using this command
+            mkcert -cert-file zellij-cert.pem -key-file zellij-key.pem zellij
+          '';
+          default = null;
+          example = "config.age.secrets.zellij-cert.path";
+        };
+
+        key = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          description = ''
+            The path to the SSL key (required if not listening on 127.0.0.1)
+
+            Can be generated using this command
+            mkcert -cert-file zellij-cert.pem -key-file zellij-key.pem zellij
+          '';
+          default = null;
+          example = "config.age.secrets.zellij-key.path";
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
+      eval "$(${lib.getExe cfg.package} setup --generate-auto-start bash)"
+    '';
+
+    programs.fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration ''
+      eval (${lib.getExe cfg.package} setup --generate-auto-start fish | string collect)
+    '';
+
+    systemd.user.services.zellij-web = lib.mkIf cfg.web.enable {
+      wantedBy = [ "default.target" ];
+      script = ''
+        zellij web --start \
+          ${lib.optionalString (null != cfg.web.ip) "--ip ${cfg.web.ip}"} \
+          ${lib.optionalString (null != cfg.web.port) "--port ${builtins.toString cfg.web.port}"} \
+          ${lib.optionalString (null != cfg.web.certificate) "--cert ${cfg.web.certificate}"} \
+          ${lib.optionalString (null != cfg.web.key) "--key ${cfg.web.key}"}
+      '';
+      path = [
+        cfg.package
+      ];
+      environment = {
+        TERM = config.users.users."${cfg.user}".shell;
+      };
+    };
+
+    users.users."${cfg.user}" = {
+      packages = [
+        cfg.package
+      ];
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.web.enable && cfg.web.openFirewall) [
+      cfg.web.port
+    ];
+  };
+}
