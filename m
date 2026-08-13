From: "Mathew Polzin" <mpolzin@workwithopal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: more discoverability for plugin type option
Date: Thu, 13 Aug 2026 21:52:42 +0000
Message-ID: <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
In-Reply-To: <552442@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442/commits/76ad086c1d73e9b462589e7bedd7ea5056ba0d31
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/plugin-submodule.nix       |   2 +-
 pkgs/applications/editors/neovim/utils.nix    |   5 +
 pkgs/applications/editors/neovim/wrapper.nix  | 100 +++++++++++++++++-
 3 files changed, 104 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
index dce427c49798..7fe1df4a2970 100644
--- a/pkgs/applications/editors/neovim/plugin-submodule.nix
+++ b/pkgs/applications/editors/neovim/plugin-submodule.nix
@@ -22,7 +22,7 @@ let
       options = {
         config = mkOption {
           type = types.nullOr types.lines;
-          description = "viml configuration associated with this plugin.";
+          description = "Configuration associated with this plugin. Use the 'type' plugin option to set the language (viml by default).";
           default = null;
           example = "set title";
         };
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index beca1cf1d4e2..31836dd316f8 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -70,6 +70,11 @@ let
     #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
     #       optional = false;
     #     }
+    #     {
+    #       plugin = vimPlugins.far-vim;
+    #       type   = "lua";
+    #       config = "vim.g['far#source'] = 'rg'";
+    #     }
     #     vimPlugins.vim-fugitive
     #  ]
     plugins:
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 47b37f1a8e28..71b7066367de 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -23,6 +23,92 @@ let
   # inherit interpreter from neovim
   lua = neovim-unwrapped.lua;
 
+  /**
+    Build a wrapped Neovim with built-in configuration.
+
+    This is a lower-level alternative to wrapNeovim conceived to handle more
+    usecases when wrapping neovim. The interface is being actively worked on so
+    expect breakage. use `wrapNeovim` instead if you want a stable alternative
+
+    # Inputs
+    `attrs`
+    : Configuration for the wrapped Neovim application. See properties below.
+
+    # Configuration Properties
+    `extraName` (defaults to `""`)
+
+    `autoconfigure` (defaults to `true`)
+    : Certain plugins need a custom configuration (available in passthru.initLua) to work with nix. If true, the wrapper automatically appends those snippets when necessary
+
+    `autowrapRuntimeDeps` (defaults to `true`)
+    : Append to PATH runtime deps of plugins
+
+    `wrapperArgs` (defaults to `[ ]`)
+    : Should contain all args but the binary. Can be either a string or list
+
+    `withPython2` (defaults to `false`)
+
+    `withPython3` (defaults to `false`)
+
+    `extraPython3Packages` (defaults to `(_: [ ])`)
+    : The function you would have passed to python3.withPackages
+
+    `waylandSupport` (defaults to `lib.meta.availableOn stdenv.hostPlatform wayland`)
+
+    `withNodeJs` (defaults to `false`)
+
+    `withPerl` (defaults to `false`)
+
+    `withRuby` (defaults to `false`)
+
+    `vimAlias` (defaults to `false`)
+    : Whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
+
+    `viAlias` (defaults to `false`)
+
+    `wrapRc` (defaults to `true`)
+    : It sets the VIMINIT environment variable to "lua dofile('${customRc}')"
+      set to false if you want to control where to save the generated config
+      (e.g., in ~/.config/init.vim or project/.nvimrc)
+
+    `neovimRcContent` (defaults to `null`)
+    : `vimL` code that should be sourced as part of the generated init.lua file
+
+    `luaRcContent` (defaults to `""`)
+    : `lua` code to put into the generated init.lua file
+
+    `packpathDirs` (defaults to `null`)
+    : DEPRECATED: entry to load in packpath
+      use 'plugins' instead
+
+    `plugins` (defaults to `[ ]`)
+    : A list of neovim plugin derivations. See example below.
+
+    `extraLuaPackages` (defaults to `(_: [ ])`)
+    : The function you would have passed to lua.withPackages
+
+    # Examples
+    :::{.example #example-neovim-plugins}
+    ## `plugins` usage example
+    ```nix
+    {
+      plugins = [
+        {
+          plugin   = vimPlugins.grug-far-nvim;
+          config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+          optional = false;
+        }
+        {
+          plugin = vimPlugins.far-vim;
+          type   = "lua";
+          config = "vim.g['far#source'] = 'rg'";
+        }
+        vimPlugins.vim-fugitive
+      ]
+    }
+    ```
+    :::
+  */
   wrapper =
     {
       extraName ? "",
@@ -64,8 +150,18 @@ let
 
       # a list of neovim plugin derivations, for instance
       #  plugins = [
-      # { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; }
-      # ]
+      #    {
+      #      plugin   = vimPlugins.grug-far-nvim;
+      #      config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+      #      optional = false;
+      #    }
+      #    {
+      #      plugin = vimPlugins.far-vim;
+      #      type   = "lua";
+      #      config = "vim.g['far#source'] = 'rg'";
+      #    }
+      #    vimPlugins.vim-fugitive
+      #  ]
       plugins ? [ ],
       # the function you would have passed to lua.withPackages
       extraLuaPackages ? (_: [ ]),
