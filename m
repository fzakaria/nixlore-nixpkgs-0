From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: move python3 deps computation to module
Date: Thu, 12 Mar 2026 00:33:59 +0000
Message-ID: <499097.patch.754cb66a44af@nixpkgs.nixlore.dev>
In-Reply-To: <499097@nixpkgs.nixlore.dev>
References: <499097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499097/commits/754cb66a44afc66468bced3892a8dcb8f3ed895e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be a simple refactor as part of self-documenting neovim
interface.
The type of `pluginPython3Packages` might be too restrictive compared to
how it's used in the while (with null ?). Hopefully it's ok.
---
 pkgs/applications/editors/neovim/module.nix | 17 ++++++++++++++---
 pkgs/applications/editors/neovim/utils.nix  |  9 ++-------
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
index 41b56b81113d..258352c4e41b 100644
--- a/pkgs/applications/editors/neovim/module.nix
+++ b/pkgs/applications/editors/neovim/module.nix
@@ -13,7 +13,7 @@ let
         optional = false;
       };
     in
-    map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
+    map (x: defaultPlugin // (if x ? plugin then x else { plugin = x; })) plugins;
 
   pluginWithConfigType =
     with lib;
@@ -78,17 +78,26 @@ in
 
     userPluginViml = lib.mkOption {
       readOnly = true;
-      type = lib.types.listOf (lib.types.lines);
+      type = lib.types.listOf lib.types.lines;
       description = ''
         The viml config set by the user.
       '';
     };
 
+    pluginPython3Packages = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
+      example = lib.literalExpression "[ (ps: [ ps.python-language-server ]) ]";
+      description = ''
+        Packages required by the plugins to work with the python3 provider.
+      '';
+    };
+
   };
 
   config =
     let
-      pluginsNormalized = normalizePlugins config.plugins;
+      pluginsNormalized = config.plugins;
     in
     {
       pluginAdvisedLua =
@@ -111,5 +120,7 @@ in
       userPluginViml = lib.foldl (
         acc: p: if p.config != null then acc ++ [ p.config ] else acc
       ) [ ] pluginsNormalized;
+
+      pluginPython3Packages = map (plugin: plugin.python3Dependencies or (_: [ ])) pluginsNormalized;
     };
 }
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index a358b96a3ba2..df9411ca269d 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -99,24 +99,19 @@ let
         inherit plugins;
       };
 
-      pluginsNormalized = normalizePlugins plugins;
+      pluginsNormalized = checked_cfg.plugins;
 
       vimPackage = normalizedPluginsToVimPackage pluginsNormalized;
 
-      getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
-
-      requiredPlugins = vimUtils.requiredPluginsForPackage vimPackage;
-      pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
     in
     {
-      # plugins' python dependencies
-      inherit pluginPython3Packages;
 
       # viml config set by the user along with the plugin
       inherit (checked_cfg)
         userPluginViml
         runtimeDeps
         pluginAdvisedLua
+        pluginPython3Packages
         ;
 
       # A Vim "package", see ':h packages'
