From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/traefik: add plugins option to install Nix-managed plugins and refactor traefik module
Date: Mon, 16 Feb 2026 10:01:39 +0000
Message-ID: <490985.patch.4265e16f575b@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/4265e16f575b1b6efd8d762d259e7e3b0db0a287
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Jack Rosenberg <github@jackr.eu>
---
 .../modules/services/web-servers/traefik.nix  | 68 +++++++++++++++++--
 1 file changed, 61 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index c8005fff855d..6c2cfa123a67 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -15,6 +15,7 @@ let
     path
     str
     submodule
+    package
     ;
   inherit (lib)
     attrByPath
@@ -22,6 +23,7 @@ let
     concatStringsSep
     filter
     getExe
+    id
     literalExpression
     maintainers
     mapAttrs'
@@ -249,6 +251,14 @@ in
         };
       };
     };
+    localPlugins = mkOption {
+      default = [ ];
+      type = listOf package;
+      example = literalExpression "[ pkgs.fosrl-badger pkgs.geoblock ]";
+      description = ''
+        List of local plugins to be added to the `localPlugins` attribute in the install configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
+      '';
+    };
 
     dataDir = mkOption {
       default = "/var/lib/traefik";
@@ -405,6 +415,15 @@ in
               remove ./traefik.nix (map (attr: attr.file) opt.routing.settings.definitionsWithLocations)
             )
           }
+      ''
+      ++ optional (!builtins.all id (map (plugin: plugin._isTraefikPlugin or false) cfg.localPlugins)) ''
+        Some of the Traefik local plugins in 'services.traefik.localPlugins' may be misconfigured.
+        The following paths are built from derivations that do not have the '_isTraefikPlugin' attribute set to 'true':
+        - ${
+          concatMapStringsSep "\n- " (badPlugin: badPlugin.outPath) (
+            filter (plugin: plugin._isTraefikPlugin or false) cfg.localPlugins
+          )
+        }
       '';
 
     # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
@@ -418,13 +437,22 @@ in
       routing.files = mkIf (!(isDefault "install.file")) {
         "custom-migrated".settings = cfg.routing.settings;
       };
-      install.settings = mkIf (cfg.routing.dir != null || !(isDefault "routing.file")) {
-        providers.file = {
-          directory = mkIf (cfg.routing.dir != null) cfg.routing.dir;
-          filename = mkIf (!(isDefault "routing.file")) cfg.routing.file;
-          watch = mkDefault true;
-        };
-      };
+      install.settings = mkMerge [
+
+        (mkIf (cfg.localPlugins != [ ]) {
+          experimental.localPlugins = lib.listToAttrs (
+            map (plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }) cfg.localPlugins
+          );
+        })
+
+        (mkIf (cfg.routing.dir != null || !(isDefault "routing.file")) {
+          providers.file = {
+            directory = mkIf (cfg.routing.dir != null) cfg.routing.dir;
+            filename = mkIf (!(isDefault "routing.file")) cfg.routing.file;
+            watch = mkDefault true;
+          };
+        })
+      ];
     };
 
     systemd.services.traefik = {
@@ -437,6 +465,18 @@ in
       unitConfig.Documentation = "https://doc.traefik.io/traefik/";
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
+        # ExecStartPre = mkIf (cfg.localPlugins != [ ]) (
+        #   pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
+        #     ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
+        #       toString (
+        #         pkgs.symlinkJoin {
+        #           name = "traefik-plugins";
+        #           paths = cfg.localPlugins;
+        #         }
+        #       )
+        #     } plugins-local
+        #   ''
+        # );
         ExecStart = "${getExe cfg.package} --configfile=${installFile}";
         Type = "notify";
         User = cfg.user;
@@ -488,6 +528,20 @@ in
           }
         ) cfg.routing.files)
       ))
+      mkIf
+      (cfg.localPlugins != [ ])
+      {
+        "${cfg.dataDir}/plugins-local"."L+" = {
+          inherit (cfg) user group;
+          mode = "0700";
+          argument = toString (
+            pkgs.symlinkJoin {
+              name = "traefik-plugins";
+              paths = cfg.localPlugins;
+            }
+          );
+        };
+      }
     ];
 
     users = {
