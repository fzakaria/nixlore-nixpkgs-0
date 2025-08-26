From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/traefik: add plugins option to install Nix-managed plugins and refactor traefik module
Date: Tue, 26 Aug 2025 10:15:17 +0000
Message-ID: <437073.patch.9b7ed1134308@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/9b7ed1134308691db39d08013644b00fb813e7df
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Jack Rosenberg <github@jackr.eu>
---
 .../modules/services/web-servers/traefik.nix  | 90 +++++++++++++------
 1 file changed, 63 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 86534f291ee7..ecc981ef07ab 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.traefik;
 
@@ -21,7 +19,7 @@ let
   staticConfigFile =
     if cfg.staticConfigFile == null then
       format.generate "config.toml" (
-        recursiveUpdate cfg.staticConfigOptions {
+        lib.recursiveUpdate cfg.staticConfigOptions {
           providers.file.filename = "${dynamicConfigFile}";
         }
       )
@@ -33,19 +31,19 @@ let
 in
 {
   options.services.traefik = {
-    enable = mkEnableOption "Traefik web server";
+    enable = lib.mkEnableOption "Traefik web server";
 
-    staticConfigFile = mkOption {
+    staticConfigFile = lib.mkOption {
       default = null;
-      example = literalExpression "/path/to/static_config.toml";
-      type = types.nullOr types.path;
+      example = lib.literalExpression "/path/to/static_config.toml";
+      type = with lib.types; nullOr path;
       description = ''
         Path to traefik's static configuration to use.
         (Using that option has precedence over `staticConfigOptions` and `dynamicConfigOptions`)
       '';
     };
 
-    staticConfigOptions = mkOption {
+    staticConfigOptions = lib.mkOption {
       description = ''
         Static configuration for Traefik.
       '';
@@ -61,17 +59,17 @@ in
       };
     };
 
-    dynamicConfigFile = mkOption {
+    dynamicConfigFile = lib.mkOption {
       default = null;
-      example = literalExpression "/path/to/dynamic_config.toml";
-      type = types.nullOr types.path;
+      example = lib.literalExpression "/path/to/dynamic_config.toml";
+      type = with lib.types; nullOr path;
       description = ''
         Path to traefik's dynamic configuration to use.
         (Using that option has precedence over `dynamicConfigOptions`)
       '';
     };
 
-    dynamicConfigOptions = mkOption {
+    dynamicConfigOptions = lib.mkOption {
       description = ''
         Dynamic configuration for Traefik.
       '';
@@ -87,17 +85,26 @@ in
       };
     };
 
-    dataDir = mkOption {
+    plugins = lib.mkOption {
+      default = [ ];
+      type = with lib.types; listOf package;
+      example = lib.literalExpression "[ pkgs.fosrl-badger ]";
+      description = ''
+        List of plugins to be added to the `localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
+      '';
+    };
+
+    dataDir = lib.mkOption {
       default = "/var/lib/traefik";
-      type = types.path;
+      type = lib.types.path;
       description = ''
         Location for any persistent data traefik creates, ie. acme
       '';
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       default = "traefik";
-      type = types.str;
+      type = lib.types.str;
       example = "docker";
       description = ''
         Set the group that traefik runs under.
@@ -105,11 +112,11 @@ in
       '';
     };
 
-    package = mkPackageOption pkgs "traefik" { };
+    package = lib.mkPackageOption pkgs "traefik" { };
 
-    environmentFiles = mkOption {
+    environmentFiles = lib.mkOption {
       default = [ ];
-      type = types.listOf types.path;
+      type = with lib.types; listOf path;
       example = [ "/run/secrets/traefik.env" ];
       description = ''
         Files to load as environment file. Environment variables from this file
@@ -118,8 +125,24 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
+  config = lib.mkIf cfg.enable {
+    services.traefik.staticConfigOptions = lib.mkIf (cfg.plugins != [ ]) {
+      experimental.localPlugins = lib.listToAttrs (
+        map (plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }) cfg.plugins
+      );
+    };
+
+    warnings =
+      lib.optional (!lib.all lib.id (map (plugin: plugin._isTraefikPlugin or false) cfg.plugins))
+        ''
+          Some of the Traefik plugins in 'services.traefik.plugins' may be misconfigured.
+          The following paths are built from derivations that do not have the '_isTraefikPlugin' attribute set to 'true':
+          - ${
+            lib.concatMapStringsSep "\n- " (badPlugin: badPlugin.outPath) (
+              lib.filter (plugin: plugin._isTraefikPlugin or false) cfg.plugins
+            )
+          }
+        '';
 
     systemd.services.traefik = {
       description = "Traefik web server";
@@ -130,12 +153,25 @@ in
       startLimitBurst = 5;
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
-        ExecStartPre = lib.optional (cfg.environmentFiles != [ ]) (
-          pkgs.writeShellScript "pre-start" ''
-            umask 077
-            ${pkgs.envsubst}/bin/envsubst -i "${staticConfigFile}" > "${finalStaticConfigFile}"
-          ''
-        );
+        ExecStartPre =
+          lib.optional (cfg.environmentFiles != [ ]) (
+            pkgs.writeShellScript "traefik-pre-start-envsubst" ''
+              umask 077
+              ${lib.getExe pkgs.envsubst} -i "${staticConfigFile}" > "${finalStaticConfigFile}"
+            ''
+          )
+          ++ lib.optional (cfg.plugins != [ ]) (
+            pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
+              ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
+                toString (
+                  pkgs.symlinkJoin {
+                    name = "traefik-plugins";
+                    paths = cfg.plugins;
+                  }
+                )
+              } plugins-local
+            ''
+          );
         ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
         Type = "simple";
         User = "traefik";
