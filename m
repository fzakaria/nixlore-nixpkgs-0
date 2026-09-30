From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/adguardhome: migrate host and port options to RFC 42-style settings
Date: Wed, 30 Sep 2026 00:17:59 +0000
Message-ID: <568438.patch.861f76e48af4@nixpkgs.nixlore.dev>
In-Reply-To: <568438@nixpkgs.nixlore.dev>
References: <568438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568438/commits/861f76e48af481d54ccf4701d65304abcab1f04a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/adguardhome.nix       | 79 +++++++++++++------
 nixos/tests/adguardhome.nix                   | 19 ++++-
 2 files changed, 70 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 51b501f186d7..01fa8b0226e7 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -1,13 +1,18 @@
 {
   config,
+  options,
   lib,
   pkgs,
   ...
 }:
 let
   cfg = config.services.adguardhome;
+  opt = options.services.adguardhome;
   settingsFormat = pkgs.formats.yaml { };
 
+  defaultHost = "0.0.0.0";
+  defaultPort = 3000;
+
   args = lib.concatStringsSep " " (
     [
       "--no-check-update"
@@ -20,17 +25,13 @@ let
 
   minimumSchemaVersion = 23;
 
-  settings =
-    if (cfg.settings != null) then
-      lib.recursiveUpdate cfg.settings {
-        http = (cfg.settings.http or { }) // {
-          address = "${cfg.host}:${toString cfg.port}";
-        };
-      }
+  webPort =
+    if cfg.settings != null then
+      lib.toInt (lib.last (lib.splitString ":" cfg.settings.http.address))
     else
-      null;
+      defaultPort;
 
-  configFile = (settingsFormat.generate "AdGuardHome.yaml" settings).overrideAttrs (_: {
+  configFile = (settingsFormat.generate "AdGuardHome.yaml" cfg.settings).overrideAttrs (_: {
     checkPhase = "${cfg.package}/bin/AdGuardHome -c $out --check-config";
   });
 in
@@ -57,7 +58,7 @@ in
     };
 
     allowDHCP = lib.mkOption {
-      default = settings.dhcp.enabled or false;
+      default = cfg.settings.dhcp.enabled or false;
       defaultText = lib.literalExpression "config.services.adguardhome.settings.dhcp.enabled or false";
       type = bool;
       description = ''
@@ -79,20 +80,16 @@ in
       '';
     };
 
+    # deprecated in favor of `settings.http.address`
     host = lib.mkOption {
-      default = "0.0.0.0";
-      type = str;
-      description = ''
-        Host address to bind HTTP server to.
-      '';
+      type = nullOr str;
+      default = null;
+      visible = false;
     };
-
     port = lib.mkOption {
-      default = 3000;
-      type = port;
-      description = ''
-        Port to serve HTTP pages on.
-      '';
+      type = nullOr port;
+      default = null;
+      visible = false;
     };
 
     settings = lib.mkOption {
@@ -109,6 +106,14 @@ in
               Defaults to the `schema_version` supplied by `cfg.package`.
             '';
           };
+
+          http.address = lib.mkOption {
+            default = "${defaultHost}:${toString defaultPort}";
+            type = str;
+            description = ''
+              Address to serve the web interface on, in the `host:port` format.
+            '';
+          };
         };
       });
       description = ''
@@ -138,6 +143,25 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings =
+      lib.concatMap
+        (
+          name:
+          lib.optional (cfg.${name} != null) ''
+            The option `services.adguardhome.${name}' defined in ${
+              lib.showFiles opt.${name}.files
+            } is deprecated, set `services.adguardhome.settings.http.address' instead.
+          ''
+        )
+        [
+          "host"
+          "port"
+        ];
+
+    services.adguardhome.settings = lib.mkIf (cfg.host != null || cfg.port != null) {
+      http.address = "${lib.defaultTo defaultHost cfg.host}:${toString (lib.defaultTo defaultPort cfg.port)}";
+    };
+
     assertions = [
       {
         assertion = cfg.settings != null -> cfg.settings.schema_version >= minimumSchemaVersion;
@@ -145,15 +169,18 @@ in
       }
       {
         assertion =
-          settings != null -> cfg.mutableSettings || lib.hasAttrByPath [ "dns" "bootstrap_dns" ] settings;
+          cfg.settings != null
+          -> cfg.mutableSettings || lib.hasAttrByPath [ "dns" "bootstrap_dns" ] cfg.settings;
         message = "AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration";
       }
       {
         assertion =
-          settings != null
+          cfg.settings != null
           ->
             cfg.mutableSettings
-            || lib.hasAttrByPath [ "dns" "bootstrap_dns" ] settings && lib.isList settings.dns.bootstrap_dns;
+            ||
+              lib.hasAttrByPath [ "dns" "bootstrap_dns" ] cfg.settings
+              && lib.isList cfg.settings.dns.bootstrap_dns;
         message = "AdGuard setting dns.bootstrap_dns needs to be a list";
       }
     ];
@@ -174,7 +201,7 @@ in
             chmod 600 "$STATE_DIRECTORY/AdGuardHome.yaml"
           '';
         in
-        lib.optionalString (settings != null) (
+        lib.optionalString (cfg.settings != null) (
           if cfg.mutableSettings then
             ''
               if [ -e "$STATE_DIRECTORY/AdGuardHome.yaml" ]; then
@@ -239,6 +266,6 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ webPort ];
   };
 }
diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index e5249c2fafbf..37d436a5fc91 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -14,6 +14,15 @@
       };
     };
 
+    deprecatedHostPortConf = {
+      services.adguardhome = {
+        enable = true;
+
+        host = "127.0.0.1";
+        port = 12345;
+      };
+    };
+
     syslogConf = {
       services.adguardhome = {
         enable = true;
@@ -26,12 +35,11 @@
       services.adguardhome = {
         enable = true;
 
-        host = "127.0.0.1";
         mutableSettings = false;
-        port = 43074;
         settings = {
           dns.bootstrap_dns = [ "127.0.0.1" ];
           http.doh.insecure_enabled = true;
+          http.address = "127.0.0.1:43074";
         };
       };
     };
@@ -123,6 +131,13 @@
       emptyConf.wait_for_unit("adguardhome.service")
       emptyConf.wait_for_open_port(3000)
 
+    with subtest("Only setting the deprecated port option works"):
+      deprecatedHostPortConf.wait_for_unit("adguardhome.service")
+      deprecatedHostPortConf.wait_for_open_port(12345)
+      deprecatedHostPortConf.succeed(
+          "grep -qFx '  address: 127.0.0.1:12345' /var/lib/AdGuardHome/AdGuardHome.yaml"
+      )
+
     with subtest("Logging to syslog test"):
       # AdGuard is expected to fail when it cannot connect to syslog
       # hence its sufficient to look whether the service starts at all
