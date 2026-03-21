From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils: improve error message
Date: Sat, 21 Mar 2026 22:22:37 +0000
Message-ID: <502047.patch.ac610efdc284@nixpkgs.nixlore.dev>
In-Reply-To: <502047@nixpkgs.nixlore.dev>
References: <502047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502047/commits/ac610efdc28498c5a8c0c8d0a53f2289c4daefff
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

    error: The option `plugins."[definition 1-entry 1]".toto' does not exist. Definition values:
       - In `<unknown-file>': "tata"

After:
    error: The option `plugins."[definition 1-entry 1]".toto' does not exist. Definition values:
    - In `pkgs/applications/editors/neovim/plugin-submodule.nix': "tata"

I've renamed "module.nix" to "plugin-submodule.nix" in case we want to
add a similar module for the top-level wrapper.
---
 pkgs/applications/editors/neovim/module.nix   | 140 ------------------
 .../editors/neovim/plugin-submodule.nix       | 140 ++++++++++++++++++
 pkgs/applications/editors/neovim/utils.nix    |   3 +-
 3 files changed, 142 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/module.nix
 create mode 100644 pkgs/applications/editors/neovim/plugin-submodule.nix

diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
deleted file mode 100644
index 5a9ca56afb56..000000000000
--- a/pkgs/applications/editors/neovim/module.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{ config, lib, ... }:
-let
-  /*
-    transform all plugins into an attrset
-    { optional = bool; plugin = package; }
-  */
-  normalizePlugins =
-    plugins:
-    let
-      defaultPlugin = {
-        plugin = null;
-        config = null;
-        optional = false;
-      };
-    in
-    map (x: defaultPlugin // (if x ? plugin then x else { plugin = x; })) plugins;
-
-  pluginWithConfigType =
-    with lib;
-    types.submodule {
-      options = {
-        config = mkOption {
-          type = types.nullOr types.lines;
-          description = "viml configuration associated with this plugin.";
-          default = null;
-          example = "set title";
-        };
-
-        optional = mkEnableOption "optional" // {
-          description = "Don't load automatically on startup (load with :packadd)";
-        };
-
-        plugin = mkOption {
-          type = types.package;
-          example = lib.literalExpression "vimPlugins.vim-fugitive";
-          description = "vim plugin";
-        };
-      };
-    };
-
-in
-{
-  options = {
-    plugins = lib.mkOption {
-      type = with lib.types; listOf (either package pluginWithConfigType);
-      default = [ ];
-      apply = normalizePlugins;
-      example = lib.literalExpression ''
-        with pkgs.vimPlugins; [
-          yankring
-          vim-nix
-          { plugin = vim-startify;
-            config = "let g:startify_change_to_vcs_root = 0";
-          }
-        ]
-      '';
-      description = ''
-        List of vim plugins to install optionally associated with
-        configuration to be placed in init.vim.
-      '';
-    };
-
-    runtimeDeps = lib.mkOption {
-      readOnly = true;
-      type = with lib.types; listOf package;
-      description = ''
-        List of derivations required at runtime
-      '';
-    };
-
-    pluginAdvisedLua = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf lib.types.lines;
-      description = ''
-        Recommended configuration set in vim plugins via ".passthru.initLua".
-      '';
-    };
-
-    userPluginViml = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf lib.types.lines;
-      description = ''
-        The viml config set by the user.
-      '';
-    };
-
-    pluginPython3Packages = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
-      example = lib.literalExpression "[ (ps: [ ps.python-language-server ]) ]";
-      description = ''
-        Packages required by the plugins to work with the python3 provider.
-      '';
-    };
-
-    luaDependencies = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf (lib.types.nullOr lib.types.package);
-      example = lib.literalExpression "[ (lp: [ lp.mpack ]) ]";
-      description = ''
-        Lua dependencies required by the plugins.
-      '';
-    };
-  };
-
-  config =
-    let
-      pluginsNormalized = config.plugins;
-    in
-    {
-      pluginAdvisedLua =
-        let
-          op =
-            acc: normalizedPlugin:
-            acc
-            ++ lib.optional (
-              normalizedPlugin.plugin.passthru ? initLua
-            ) normalizedPlugin.plugin.passthru.initLua;
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-
-      runtimeDeps =
-        let
-          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-
-      userPluginViml = lib.foldl (
-        acc: p: if p.config != null then acc ++ [ p.config ] else acc
-      ) [ ] pluginsNormalized;
-
-      pluginPython3Packages = map (plugin: plugin.python3Dependencies or (_: [ ])) pluginsNormalized;
-
-      luaDependencies =
-        let
-          op = acc: p: acc ++ (p.plugin.requiredLuaModules or [ ]);
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-    };
-}
diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
new file mode 100644
index 000000000000..5a9ca56afb56
--- /dev/null
+++ b/pkgs/applications/editors/neovim/plugin-submodule.nix
@@ -0,0 +1,140 @@
+{ config, lib, ... }:
+let
+  /*
+    transform all plugins into an attrset
+    { optional = bool; plugin = package; }
+  */
+  normalizePlugins =
+    plugins:
+    let
+      defaultPlugin = {
+        plugin = null;
+        config = null;
+        optional = false;
+      };
+    in
+    map (x: defaultPlugin // (if x ? plugin then x else { plugin = x; })) plugins;
+
+  pluginWithConfigType =
+    with lib;
+    types.submodule {
+      options = {
+        config = mkOption {
+          type = types.nullOr types.lines;
+          description = "viml configuration associated with this plugin.";
+          default = null;
+          example = "set title";
+        };
+
+        optional = mkEnableOption "optional" // {
+          description = "Don't load automatically on startup (load with :packadd)";
+        };
+
+        plugin = mkOption {
+          type = types.package;
+          example = lib.literalExpression "vimPlugins.vim-fugitive";
+          description = "vim plugin";
+        };
+      };
+    };
+
+in
+{
+  options = {
+    plugins = lib.mkOption {
+      type = with lib.types; listOf (either package pluginWithConfigType);
+      default = [ ];
+      apply = normalizePlugins;
+      example = lib.literalExpression ''
+        with pkgs.vimPlugins; [
+          yankring
+          vim-nix
+          { plugin = vim-startify;
+            config = "let g:startify_change_to_vcs_root = 0";
+          }
+        ]
+      '';
+      description = ''
+        List of vim plugins to install optionally associated with
+        configuration to be placed in init.vim.
+      '';
+    };
+
+    runtimeDeps = lib.mkOption {
+      readOnly = true;
+      type = with lib.types; listOf package;
+      description = ''
+        List of derivations required at runtime
+      '';
+    };
+
+    pluginAdvisedLua = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf lib.types.lines;
+      description = ''
+        Recommended configuration set in vim plugins via ".passthru.initLua".
+      '';
+    };
+
+    userPluginViml = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf lib.types.lines;
+      description = ''
+        The viml config set by the user.
+      '';
+    };
+
+    pluginPython3Packages = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
+      example = lib.literalExpression "[ (ps: [ ps.python-language-server ]) ]";
+      description = ''
+        Packages required by the plugins to work with the python3 provider.
+      '';
+    };
+
+    luaDependencies = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf (lib.types.nullOr lib.types.package);
+      example = lib.literalExpression "[ (lp: [ lp.mpack ]) ]";
+      description = ''
+        Lua dependencies required by the plugins.
+      '';
+    };
+  };
+
+  config =
+    let
+      pluginsNormalized = config.plugins;
+    in
+    {
+      pluginAdvisedLua =
+        let
+          op =
+            acc: normalizedPlugin:
+            acc
+            ++ lib.optional (
+              normalizedPlugin.plugin.passthru ? initLua
+            ) normalizedPlugin.plugin.passthru.initLua;
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+
+      runtimeDeps =
+        let
+          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+
+      userPluginViml = lib.foldl (
+        acc: p: if p.config != null then acc ++ [ p.config ] else acc
+      ) [ ] pluginsNormalized;
+
+      pluginPython3Packages = map (plugin: plugin.python3Dependencies or (_: [ ])) pluginsNormalized;
+
+      luaDependencies =
+        let
+          op = acc: p: acc ++ (p.plugin.requiredLuaModules or [ ]);
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+    };
+}
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 9e95bae2ca76..04d2ac2eb6b9 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -82,7 +82,7 @@ let
       neovimConfig =
         structuredConfigure:
         let
-          module = import ./module.nix;
+          module = import ./plugin-submodule.nix;
           # Generate init.vim configuration
           cfg = (
             lib.evalModules {
@@ -97,6 +97,7 @@ let
 
       checked_cfg = neovimConfig {
         inherit plugins;
+        _file = "pkgs/applications/editors/neovim/plugin-submodule.nix";
       };
 
       pluginsNormalized = checked_cfg.plugins;
