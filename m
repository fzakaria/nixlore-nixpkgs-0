From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/traefik: add plugins option to install Nix-managed plugins
Date: Mon, 25 Aug 2025 14:35:37 +0000
Message-ID: <436793.patch.3c573e209bd4@nixpkgs.nixlore.dev>
In-Reply-To: <436793@nixpkgs.nixlore.dev>
References: <436793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436793/commits/3c573e209bd4c6006a56000723c69412c13fcf17
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../modules/services/web-servers/traefik.nix  | 38 ++++++++++++++++---
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 86534f291ee7..6e52920a94a6 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -87,6 +87,15 @@ in
       };
     };
 
+    plugins = mkOption {
+      default = [ ];
+      type = types.listOf types.package;
+      example = lib.literalExpression "[ pkgs.fosrl-badger ]";
+      description = ''
+        List of plugins to be added to the `localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
+      '';
+    };
+
     dataDir = mkOption {
       default = "/var/lib/traefik";
       type = types.path;
@@ -119,6 +128,10 @@ in
   };
 
   config = mkIf cfg.enable {
+    services.traefik.staticConfigOptions.experimental.localPlugins = listToAttrs (
+      map (plugin: nameValuePair plugin.pname { inherit (plugin) moduleName; }) cfg.plugins
+    );
+
     systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
 
     systemd.services.traefik = {
@@ -130,12 +143,25 @@ in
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
+          optional (cfg.plugins != [ ]) (
+            let
+              pluginsJoined = pkgs.symlinkJoin {
+                name = "traefik-plugins";
+                paths = cfg.plugins;
+              };
+            in
+            pkgs.writeShellScript "traefik-pre-start-plugins" ''
+              umask 077
+              ${getExe' pkgs.coreutils "ln"} -s ${pluginsJoined} plugins-local
+            ''
+          )
+          ++ optional (cfg.environmentFiles != [ ]) (
+            pkgs.writeShellScript "traefik-pre-start-envsubst" ''
+              umask 077
+              ${getExe pkgs.envsubst} -i "${staticConfigFile}" > "${finalStaticConfigFile}"
+            ''
+          );
         ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
         Type = "simple";
         User = "traefik";
