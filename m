From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/traefik: add plugins option to install Nix-managed plugins and refactor traefik module
Date: Tue, 17 Feb 2026 21:30:43 +0000
Message-ID: <491513.patch.bfd08b8b369e@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/bfd08b8b369e31a32e415ea3497b5806830eeece
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Jack Rosenberg <github@jackr.eu>
---
 .../modules/services/web-servers/traefik.nix  | 54 ++++++++++++++++---
 1 file changed, 47 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 6b9c910169aa..7c4f01e189f7 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -15,6 +15,7 @@ let
     path
     str
     submodule
+    package
     ;
   inherit (lib)
     concatMapStringsSep
@@ -35,6 +36,7 @@ let
     optional
     optionalAttrs
     remove
+    id
     ;
 
   cfg = config.services.traefik;
@@ -237,6 +239,14 @@ in
         };
       };
     };
+    localPlugins = mkOption {
+      default = [ ];
+      type = listOf package;
+      example = literalExpression "[ pkgs.fosrl-badger pkgs.geoblock ]";
+      description = ''
+        List of local plugins to be added to the `localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
+      '';
+    };
 
     dataDir = mkOption {
       default = "/var/lib/traefik";
@@ -394,6 +404,15 @@ in
               remove ./traefik.nix (map (attr: attr.file) opt.dynamic.settings.definitionsWithLocations)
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
@@ -407,13 +426,22 @@ in
       dynamic.files = mkIf (cfg.dynamic.settings != opt.dynamic.settings.default) {
         "custom-migrated".settings = cfg.dynamic.settings;
       };
-      static.settings = mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != opt.dynamic.file.default) {
-        providers.file = {
-          directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
-          filename = mkIf (cfg.dynamic.file != opt.dynamic.file.default) cfg.dynamic.file;
-          watch = mkDefault true;
-        };
-      };
+      static.settings = mkMerge [
+
+        (mkIf (cfg.localPlugins != [ ]) {
+          experimental.localPlugins = lib.listToAttrs (
+            map (plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }) cfg.localPlugins
+          );
+        })
+
+        (mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != opt.dynamic.file.default) {
+          providers.file = {
+            directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
+            filename = mkIf (cfg.dynamic.file != opt.dynamic.file.default) cfg.dynamic.file;
+            watch = mkDefault true;
+          };
+        })
+      ];
     };
 
     systemd.services.traefik = {
@@ -426,6 +454,18 @@ in
       unitConfig.Documentation = "https://doc.traefik.io/traefik/";
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
+        ExecStartPre = mkIf (cfg.localPlugins != [ ]) (
+          pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
+            ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
+              toString (
+                pkgs.symlinkJoin {
+                  name = "traefik-plugins";
+                  paths = cfg.localPlugins;
+                }
+              )
+            } plugins-local
+          ''
+        );
         ExecStart = "${getExe cfg.package} --configfile=${staticFile}";
         Type = "notify";
         User = cfg.user;
