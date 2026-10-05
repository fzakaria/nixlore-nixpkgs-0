From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/navidrome: adapt to new plugin options
Date: Mon, 05 Oct 2026 23:21:28 +0000
Message-ID: <570661.patch.a119e652a4fd@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661/commits/a119e652a4fd37dee4e5d317477f561576a71e1b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 58 ++++++++++++++--------
 1 file changed, 37 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index b5ba970467e5..9ecdb0bfe770 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -8,22 +8,23 @@
 let
   inherit (lib)
     literalExpression
-    mkDefault
     mkEnableOption
     mkPackageOption
     mkOption
+    mkChangedOptionModule
     maintainers
-    optionals
     optionalString
+    findFirst
+    attrValues
     ;
   inherit (lib.types)
-    addCheck
     bool
     listOf
     package
     port
     str
     submodule
+    functionTo
     ;
   inherit (pkgs)
     writeShellScriptBin
@@ -33,40 +34,55 @@ let
   settingsFormat = pkgs.formats.json { };
 in
 {
+  imports = [
+    (mkChangedOptionModule [ "services" "navidrome" "plugins" ] [ "services" "navidrome" "withPlugins" ]
+      (
+        config:
+        (
+          p:
+          (map (
+            old_plugin:
+            (findFirst (
+              new_plugin: new_plugin.name or "not-pkg" == old_plugin.name
+            ) (throw "plugin ${old_plugin} does not exist in navidromePlugins") (attrValues p))
+          ))
+            config.services.navidrome.plugins
+        )
+      )
+    )
+  ];
+
   options = {
+
     services.navidrome = {
 
       enable = mkEnableOption "Navidrome music server";
 
       package = mkPackageOption pkgs "navidrome" { };
 
-      plugins = mkOption {
-        type = listOf (
-          addCheck package (p: p.isNavidromePlugin or false)
-          // {
-            name = "navidrome plugin";
-            description = "package that is a navidrome plugin";
-          }
+      withPlugins = mkOption {
+        type = functionTo (
+          listOf (
+            package
+            // {
+              name = "navidrome plugin";
+              description = "wasm plugins loaded by Navidrome";
+            }
+          )
         );
-        default = [ ];
-        description = "List of Navidrome plugins";
+        default = _: [ ];
+        description = "Plugins to bundle with Navidrome";
         example = literalExpression ''
-          with pkgs.pkgsCross.wasi32.navidromePlugins; [
-            listenbrainz-daily-playlist
-          ];
+          p: [ p.listenbrainz-daily-playlist ];
         '';
       };
 
       finalPackage = mkOption {
         type = package;
         readOnly = true;
-        default = cfg.package.override {
-          inherit (cfg) plugins;
-        };
+        default = cfg.package.withPlugins cfg.withPlugins;
         defaultText = literalExpression ''
-          config.services.navidrome.package.override {
-            inherit (config.services.navidrome) plugins;
-          }
+          cfg.package.withPlugins cfg.withPlugins;
         '';
         description = "The final navidrome package including all selected plugins.";
       };
