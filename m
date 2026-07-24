From: "Michael van Straten" <michael@vanstraten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 07:18:58 +0000
Message-ID: <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150/commits/efb8403c4bae20e9e3d26733c596596197c5b5c2
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/qbittorrent.nix  | 26 ++++++--
 nixos/tests/qbittorrent.nix                   | 65 ++++++++++++++++++-
 2 files changed, 86 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 14ecbcf2d807..9d410d3a5bb6 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -53,7 +53,7 @@ let
       else
         mkKeyValueDefault { } sep k v;
   };
-  configFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);
+  generatedConfigFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);
 in
 {
   options.services.qbittorrent = {
@@ -136,6 +136,15 @@ in
       '';
     };
 
+    configFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = ''
+        Path to a {file}`qBittorrent.conf` file to use instead of the one generated from the {option}`services.qbittorrent.serverConfig` option.
+        Note that this configuration file cannot be strictly enforced, since it needs to be writable by qBittorrent.
+      '';
+    };
+
     extraArgs = mkOption {
       type = listOf str;
       default = [ ];
@@ -148,6 +157,13 @@ in
     };
   };
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.configFile == null || cfg.serverConfig == { };
+        message = "Can not set both services.qbittorrent.serverConfig and services.qbittorrent.configFile";
+      }
+    ];
+
     systemd = {
       tmpfiles.settings = {
         qbittorrent = {
@@ -170,7 +186,7 @@ in
           "nss-lookup.target"
         ];
         wantedBy = [ "multi-user.target" ];
-        restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];
+        restartTriggers = optionals (cfg.serverConfig != { }) [ generatedConfigFile ];
 
         serviceConfig = {
           Type = "simple";
@@ -178,8 +194,10 @@ in
           Group = cfg.group;
 
           # the config file has to be writable, so we have to do this weird dance
-          ExecStartPre = lib.mkIf (cfg.serverConfig != { }) ''
-            ${pkgs.coreutils}/bin/install -Dm600 ${configFile} "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"
+          ExecStartPre = lib.mkIf (cfg.serverConfig != { } || cfg.configFile != null) ''
+            ${pkgs.coreutils}/bin/install -Dm600 ${
+              if cfg.serverConfig != { } then generatedConfigFile else cfg.configFile
+            } "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"
           '';
 
           ExecStart = utils.escapeSystemdExecArgs (
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index 8b322af746da..589c24ae92c9 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -1,4 +1,13 @@
-{ pkgs, lib, ... }:
+{
+  pkgs,
+  hostPkgs,
+  lib,
+  ...
+}:
+let
+  runtimeConfigPath = "/run/qbittorrent-secrets/qBittorrent.conf";
+  apiKey = "qbt_8nLHxYQAKLKJj2x5NJN8g8PwSwHu";
+in
 {
   name = "qbittorrent";
 
@@ -65,6 +74,13 @@
           serverConfig.Preferences.WebUI.Port = "7171";
         };
       };
+
+      specialisation.runtimeConfigFile.configuration = {
+        services.qbittorrent = {
+          serverConfig = lib.mkForce { };
+          configFile = runtimeConfigPath;
+        };
+      };
     };
   };
 
@@ -77,8 +93,16 @@
       openPorts = "${simpleSpecPath}/openPorts";
       serverConfig = "${simpleSpecPath}/serverConfig";
       serverConfigChange = "${declarativeSpecPath}/serverConfigChange";
+      runtimeConfigFile = "${declarativeSpecPath}/runtimeConfigFile";
+      runtimeConfig = hostPkgs.writeText "qBittorrent.conf" ''
+        [Preferences]
+        WebUI\Port=8282
+        WebUI\APIKey=${apiKey}
+      '';
     in
     ''
+      import json
+
       simple.start(allow_reboot=True)
       declarative.start(allow_reboot=True)
 
@@ -107,6 +131,21 @@
           )
 
 
+      def getPreferences_api(machine, port, post_creds):
+          qb_url = f"http://localhost:{port}"
+          api_url = f"{qb_url}/api/v2"
+          cookie_path = "/tmp/qbittorrent.cookie"
+
+          machine.succeed(
+              f'curl --header "Referer: {qb_url}" \
+              --data "{post_creds}" {api_url}/auth/login \
+              -c {cookie_path}'
+          )
+          return json.loads(
+              machine.succeed(f"curl --fail {api_url}/app/preferences -b {cookie_path}")
+          )
+
+
       # A randomly generated password is printed in the service log when no
       # password it set
       def get_temp_pass(machine):
@@ -189,5 +228,29 @@
       with subtest("changes in serverConfig are applied correctly"):
           declarative.succeed("${serverConfigChange}/bin/switch-to-configuration test")
           test_webui(declarative, 7171)
+
+      with subtest("configFile outside of the nix store is read by qbittorrent"):
+          declarative.copy_from_host(
+              "${runtimeConfig}", "${runtimeConfigPath}"
+          )
+
+          declarative.succeed("${runtimeConfigFile}/bin/switch-to-configuration test")
+
+          test_webui(declarative, 8282)
+
+          declarative.succeed(
+              "systemctl cat qbittorrent.service |"
+              " grep -q ${runtimeConfigPath}"
+          )
+
+          temp_pass = get_temp_pass(declarative)
+
+          prefs = getPreferences_api(
+              machine=declarative,
+              port=8282,
+              post_creds=f"username=admin&password={temp_pass}",
+          )
+          assert prefs["web_ui_port"] == 8282, prefs["web_ui_port"]
+          assert prefs["web_ui_api_key"] == "${apiKey}", prefs["web_ui_api_key"]
     '';
 }
