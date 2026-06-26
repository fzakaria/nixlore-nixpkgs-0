From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ha-linky: init at 1.8.0
Date: Fri, 26 Jun 2026 19:42:32 +0000
Message-ID: <535785.patch.e619ea3c7d42@nixpkgs.nixlore.dev>
In-Reply-To: <535785@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785/commits/e619ea3c7d42bdd401b23f59f7c3713ff804bde0
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/home-automation/ha-linky.nix     | 87 +++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/ha-linky.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0fd01c232583..96e9544d34e9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -730,6 +730,7 @@
   ./services/home-automation/esphome.nix
   ./services/home-automation/evcc.nix
   ./services/home-automation/govee2mqtt.nix
+  ./services/home-automation/ha-linky.nix
   ./services/home-automation/home-assistant-matter-hub.nix
   ./services/home-automation/home-assistant.nix
   ./services/home-automation/homebridge.nix
diff --git a/nixos/modules/services/home-automation/ha-linky.nix b/nixos/modules/services/home-automation/ha-linky.nix
new file mode 100644
index 000000000000..729b8d73de1d
--- /dev/null
+++ b/nixos/modules/services/home-automation/ha-linky.nix
@@ -0,0 +1,87 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.services.ha-linky;
+  format = pkgs.formats.json { };
+in
+
+{
+  options.services.ha-linky = {
+    enable = mkEnableOption "Linky, an Home Assistant app to sync Energy dashboards with your Linky smart meter";
+
+    package = mkPackageOption pkgs "ha-linky" { };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/ha-linky-secrets";
+      description = ''
+        Environment file use to pass variables and secrets into the runtime.
+      '';
+    };
+
+    settings = mkOption {
+      type = format.type;
+      description = ''
+        ha-linky configuraiton as a nix attribute set. It supports substitution using `envsubst` from the `environmentFile`.
+
+        Check [ha-linky's README](https://github.com/bokub/ha-linky) for possible options.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.ha-linky =
+      let
+        configFile = format.generate "options.json" cfg.settings;
+        configPath = "/run/ha-linky/options.json";
+      in
+      {
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        environment = {
+          CONFIG_PATH = configPath;
+        };
+
+        serviceConfig = {
+          EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
+          ExecStartPre = utils.escapeSystemdExecArgs [
+            (lib.getExe pkgs.envsubst)
+            "-i"
+            configFile
+            "-o"
+            configPath
+          ];
+          ExecStart = utils.escapeSystemdExecArgs [
+            (lib.getExe cfg.package)
+          ];
+          DynamicUser = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectHome = true;
+          Restart = "on-failure";
+          RuntimeDirectory = "ha-linky";
+          StateDirectory = "ha-linky";
+          User = "evcc";
+        };
+      };
+  };
+
+  meta.maintainers = with lib.maintainers; [ ratcornu ];
+}
