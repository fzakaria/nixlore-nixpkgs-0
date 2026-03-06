From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovimUtils: migrate to by-name
Date: Fri, 06 Mar 2026 21:14:15 +0000
Message-ID: <497361.patch.93f84ff273f6@nixpkgs.nixlore.dev>
In-Reply-To: <497361@nixpkgs.nixlore.dev>
References: <497361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497361/commits/93f84ff273f6fca81a9e8fae8c6309ab83863a4d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/build-neovim-plugin.nix    |  52 ---
 .../neovim/to-nvim-treesitter-grammar.sh      |  36 --
 pkgs/applications/editors/neovim/utils.nix    | 395 -----------------
 .../ne/neovimUtils/build-neovim-plugin.nix    |  52 +++
 pkgs/by-name/ne/neovimUtils/package.nix       | 412 ++++++++++++++++++
 .../neovimUtils/to-nvim-treesitter-grammar.sh |  36 ++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   3 -
 8 files changed, 501 insertions(+), 486 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/build-neovim-plugin.nix
 delete mode 100644 pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
 delete mode 100644 pkgs/applications/editors/neovim/utils.nix
 create mode 100644 pkgs/by-name/ne/neovimUtils/build-neovim-plugin.nix
 create mode 100644 pkgs/by-name/ne/neovimUtils/package.nix
 create mode 100644 pkgs/by-name/ne/neovimUtils/to-nvim-treesitter-grammar.sh

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
deleted file mode 100644
index 09be43bdf14f..000000000000
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  lua,
-  toVimPlugin,
-}:
-let
-  # sanitizeDerivationName
-  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
-in
-
-# function to create vim plugin from lua packages that are already packaged in
-# luaPackages
-{
-  # the lua derivation to convert into a neovim plugin
-  luaAttr ? (lua.pkgs.${normalizeName attrs.pname}),
-  ...
-}@attrs:
-let
-  originalLuaDrv =
-    if (lib.typeOf luaAttr == "string") then
-      lib.warn
-        "luaAttr as string is deprecated since September 2024. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)"
-        lua.pkgs.${normalizeName luaAttr}
-    else
-      luaAttr;
-
-  luaDrv = originalLuaDrv.overrideAttrs (old: {
-    version = attrs.version or old.version;
-    __intentionallyOverridingVersion = true;
-    rockspecVersion = old.rockspecVersion;
-
-    extraConfig = ''
-      -- to create a flat hierarchy
-      lua_modules_path = "lua"
-    '';
-  });
-
-  finalDrv = toVimPlugin (
-    luaDrv.overrideAttrs (
-      old:
-      attrs
-      // {
-        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
-          lua.pkgs.luarocksMoveDataFolder
-        ];
-        version = "${originalLuaDrv.version}-unstable-${old.version}";
-        __intentionallyOverridingVersion = true;
-      }
-    )
-  );
-in
-finalDrv
diff --git a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
deleted file mode 100644
index 24e8428ef483..000000000000
--- a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
+++ /dev/null
@@ -1,36 +0,0 @@
-echo "Sourcing to-nvim-treesitter-grammar.sh"
-
-toNvimTreesitterGrammar() {
-    echo "Executing toNvimTreesitterGrammar"
-
-    mkdir -p "$out/parser"
-    ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
-
-    if [ "$installQueries" != 1 ]; then
-        echo "Installing queries is disabled: installQueries=$installQueries"
-        return
-    fi
-
-    echo "Installing queries for $grammarName"
-
-    mkdir -p "$out/queries/$grammarName"
-    if [ -d "$origGrammar/queries/$grammarName" ]; then
-        echo "Moving queries from neovim queries dir"
-        for file in "$origGrammar/queries/$grammarName/"*; do
-            ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
-        done
-    else
-        if [ -d "$origGrammar/queries" ]; then
-            echo "Moving queries from standard queries dir"
-
-            for file in "$origGrammar/queries/"*; do
-                ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
-            done
-        else
-            echo "Missing queries for $grammarName"
-        fi
-    fi
-}
-
-echo "Using toNvimTreesitterGrammar"
-preDistPhases+=" toNvimTreesitterGrammar"
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
deleted file mode 100644
index 23968bf21d0e..000000000000
--- a/pkgs/applications/editors/neovim/utils.nix
+++ /dev/null
@@ -1,395 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeSetupHook,
-  callPackage,
-  config,
-  vimUtils,
-  vimPlugins,
-  nodejs,
-  neovim-unwrapped,
-  bundlerEnv,
-  ruby,
-  lua,
-  python3Packages,
-  wrapNeovimUnstable,
-}:
-let
-  inherit (vimUtils) toVimPlugin;
-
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
-    map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
-
-  /**
-    accepts a list of normalized plugins and convert them into a vim package
-
-    # Type
-
-    ```
-    normalizedPluginsToVimPackage :: [AttrSet] -> AttrSet
-    ```
-
-    # Examples
-    :::{.example}
-
-    ```nix
-    normalizedPluginsToVimPackage [ { plugin = vim-fugitive; optional = false'} ]
-    => { start = [ vim-fugitive ]; opt = []; }
-    :::
-  */
-  normalizedPluginsToVimPackage =
-    normalizedPlugins:
-    let
-      pluginsPartitioned = lib.partition (x: x.optional == true) normalizedPlugins;
-    in
-    {
-      start = map (x: x.plugin) pluginsPartitioned.wrong;
-      opt = map (x: x.plugin) pluginsPartitioned.right;
-    };
-
-  /**
-    * Builds a vim package (see ':h packages') with additional info:
-    - the user lua configuration (specified by user)
-    - the advised and advised by nixpkgs in passthru.initLua)
-    - runtime dependencies (specified in plugins' "runtimeDeps")
-    - plugin dependencies (vim plugins, python deps)
-  */
-  makeVimPackageInfo =
-    # a list of neovim plugin derivations, for instance
-    #  [
-    #     {
-    #       plugin   = vimPlugins.grug-far-nvim;
-    #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
-    #       optional = false;
-    #     }
-    #     vimPlugins.vim-fugitive
-    #  ]
-    plugins:
-
-    let
-      pluginsNormalized = normalizePlugins plugins;
-
-      vimPackage = normalizedPluginsToVimPackage pluginsNormalized;
-
-      userPluginViml = lib.foldl (
-        acc: p: if p.config != null then acc ++ [ p.config ] else acc
-      ) [ ] pluginsNormalized;
-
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
-      getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
-
-      requiredPlugins = vimUtils.requiredPluginsForPackage vimPackage;
-      pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
-    in
-    {
-      # plugins' python dependencies
-      inherit pluginPython3Packages;
-
-      # viml config set by the user along with the plugin
-      inherit userPluginViml;
-
-      # recommended configuration set in vim plugins ".passthru.initLua"
-      inherit pluginAdvisedLua;
-
-      # A Vim "package", see ':h packages'
-      # You most likely want to use vimPackage as follows:
-      #     packpathDirs.myNeovimPackages = vimPackage;
-      #     finalPackdir = neovimUtils.packDir packpathDirs;
-      inherit vimPackage;
-
-      runtimeDeps =
-        let
-          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-
-    };
-
-  /*
-    returns everything needed for the caller to wrap its own neovim:
-    - the generated content of the future init.vim
-    - the arguments to wrap neovim with
-    The caller is responsible for writing the init.vim and adding it to the wrapped
-    arguments (["-u" writeText "init.vim" GENERATEDRC)]).
-    This makes it possible to write the config anywhere: on a per-project basis
-    .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
-    Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc won't be loaded
-    anymore, $MYVIMRC won't be set etc
-  */
-  makeNeovimConfig =
-    {
-      customRC ? "",
-      customLuaRC ? "",
-      # the function you would have passed to lua.withPackages
-      extraLuaPackages ? (_: [ ]),
-      ...
-    }@attrs:
-    let
-      luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
-    in
-    attrs
-    // {
-      neovimRcContent = customRC;
-      luaRcContent =
-        if attrs ? luaRcContent then
-          lib.warn "makeNeovimConfig: luaRcContent parameter is deprecated. Please use customLuaRC instead." attrs.luaRcContent
-        else
-          customLuaRC;
-      wrapperArgs = lib.optionals (luaEnv != null) [
-        "--prefix"
-        "LUA_PATH"
-        ";"
-        (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
-        "--prefix"
-        "LUA_CPATH"
-        ";"
-        (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
-      ];
-    };
-
-  # to keep backwards compatibility for people using neovim.override
-  legacyWrapper =
-    neovim:
-    {
-      extraMakeWrapperArgs ? "",
-      # the function you would have passed to python.withPackages
-      extraPythonPackages ? (_: [ ]),
-      # the function you would have passed to python.withPackages
-      withPython3 ? false,
-      extraPython3Packages ? (_: [ ]),
-      # the function you would have passed to lua.withPackages
-      extraLuaPackages ? (_: [ ]),
-      withNodeJs ? false,
-      withRuby ? false,
-      vimAlias ? false,
-      viAlias ? false,
-      configure ? { },
-      extraName ? "",
-    }:
-    let
-
-      # we convert from the old configure.format to
-      plugins =
-        if builtins.hasAttr "plug" configure then
-          throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
-        else
-          lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or { }));
-      genPlugin =
-        packageName:
-        {
-          start ? [ ],
-          opt ? [ ],
-        }:
-        start
-        ++ (map (p: {
-          plugin = p;
-          optional = true;
-        }) opt);
-
-      res = makeNeovimConfig {
-        inherit withPython3;
-        inherit extraPython3Packages;
-        inherit extraLuaPackages;
-        inherit
-          withNodeJs
-          withRuby
-          viAlias
-          vimAlias
-          ;
-        customRC = configure.customRC or "";
-        customLuaRC = configure.customLuaRC or "";
-        inherit plugins;
-        inherit extraName;
-      };
-    in
-    wrapNeovimUnstable neovim (
-      res
-      // {
-        wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
-        wrapRc = (configure != { });
-      }
-    );
-
-  /*
-    Generate vim.g.<LANG>_host_prog lua rc to setup host providers
-
-    Mapping a boolean argument to a key that tells us whether to add
-        vim.g.<LANG>_host_prog=$out/bin/nvim-<LANG>
-    Or this:
-        let g:loaded_${prog}_provider=0
-    While the latter tells nvim that this provider is not available
-  */
-  generateProviderRc =
-    {
-      withPython3 ? false,
-      withNodeJs ? false,
-      withRuby ? false,
-      # Perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
-      withPerl ? false,
-
-      # so that we can pass the full neovim config while ignoring it
-      ...
-    }:
-    let
-      hostprog_check_table = {
-        node = withNodeJs;
-        python = false;
-        python3 = withPython3;
-        ruby = withRuby;
-        perl = withPerl;
-      };
-
-      genProviderCommand =
-        prog: withProg:
-        if withProg then
-          "vim.g.${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
-        else
-          "vim.g.loaded_${prog}_provider=0";
-
-      hostProviderLua = lib.mapAttrsToList genProviderCommand hostprog_check_table;
-    in
-    lib.concatStringsSep ";" hostProviderLua;
-
-  /*
-    Converts a lua package into a neovim plugin.
-    Does so by installing the lua package with a flat hierarchy of folders
-  */
-  buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {
-    inherit (vimUtils) toVimPlugin;
-    inherit lua;
-  };
-
-  grammarToPlugin =
-    grammar:
-    # If the grammar has already been processed by this function, return it as-is.
-    # This makes the function idempotent and prevents double-wrapping which mangles
-    # the names of the generated parser files.
-    if grammar ? origGrammar then
-      grammar
-    else
-      let
-        name = lib.pipe grammar [
-          lib.getName
-
-          # added in buildGrammar
-          (lib.removeSuffix "-grammar")
-
-          # grammars from tree-sitter.builtGrammars
-          (lib.removePrefix "tree-sitter-")
-          (lib.replaceStrings [ "-" ] [ "_" ])
-        ];
-
-        nvimGrammars = lib.mapAttrsToList (
-          name: value:
-          value.origGrammar
-            or (throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
-        ) vimPlugins.nvim-treesitter.grammarPlugins;
-        isNvimGrammar = x: builtins.elem x nvimGrammars;
-
-        toNvimTreesitterGrammar = makeSetupHook {
-          name = "to-nvim-treesitter-grammar";
-        } ./to-nvim-treesitter-grammar.sh;
-      in
-
-      (toVimPlugin (
-        stdenv.mkDerivation (finalAttrs: {
-          pname = "nvim-treesitter-grammar-${name}";
-          inherit (grammar) version;
-
-          origGrammar = grammar;
-          grammarName = name;
-
-          # Queries for nvim-treesitter's (not just tree-sitter's) officially
-          # supported languages are bundled with nvim-treesitter
-          # Queries from repositories for such languages are incompatible
-          # with nvim's implementation of treesitter.
-          #
-          # We try our best effort to only include queries for niche languages
-          # (there are grammars for them in nixpkgs, but they're in
-          # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
-          # only includes officially supported languages)
-          #
-          # To use grammar for a niche language, users usually do:
-          #   packages.all.start = with final.vimPlugins; [
-          #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
-          #   ]
-          #
-          # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
-          installQueries = !isNvimGrammar grammar;
-
-          dontUnpack = true;
-          __structuredAttrs = true;
-
-          nativeBuildInputs = [ toNvimTreesitterGrammar ];
-
-          passthru = grammar.passthru or { } // {
-            isTreesitterGrammar = true;
-          };
-
-          meta = {
-            platforms = lib.platforms.all;
-          }
-          // grammar.meta;
-        })
-      ));
-
-  /*
-    Fork of vimUtils.packDir that additionally generates a propagated-build-inputs-file that
-    can be used by the lua hooks to generate a proper LUA_PATH
-
-    Generates a packpath folder as expected by vim
-       Example:
-       packDir ( {myVimPackage = { start = [ vimPlugins.vim-fugitive ]; opt = []; }; })
-       => "/nix/store/xxxxx-pack-dir"
-  */
-  packDir =
-    packages:
-    let
-      rawPackDir = vimUtils.packDir packages;
-    in
-    rawPackDir.override {
-      postBuild = ''
-        mkdir $out/nix-support
-        for i in $(find -L $out -name propagated-build-inputs ); do
-          cat "$i" >> $out/nix-support/propagated-build-inputs
-        done
-      '';
-    };
-
-in
-{
-  inherit makeNeovimConfig;
-  inherit makeVimPackageInfo;
-  inherit generateProviderRc;
-  inherit legacyWrapper;
-  inherit grammarToPlugin;
-  inherit packDir;
-  inherit normalizePlugins normalizedPluginsToVimPackage;
-
-  inherit buildNeovimPlugin;
-}
-// lib.optionalAttrs config.allowAliases {
-  buildNeovimPluginFrom2Nix = throw "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin; # converted to throw on 2025-12-30
-}
diff --git a/pkgs/by-name/ne/neovimUtils/build-neovim-plugin.nix b/pkgs/by-name/ne/neovimUtils/build-neovim-plugin.nix
new file mode 100644
index 000000000000..09be43bdf14f
--- /dev/null
+++ b/pkgs/by-name/ne/neovimUtils/build-neovim-plugin.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  lua,
+  toVimPlugin,
+}:
+let
+  # sanitizeDerivationName
+  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
+in
+
+# function to create vim plugin from lua packages that are already packaged in
+# luaPackages
+{
+  # the lua derivation to convert into a neovim plugin
+  luaAttr ? (lua.pkgs.${normalizeName attrs.pname}),
+  ...
+}@attrs:
+let
+  originalLuaDrv =
+    if (lib.typeOf luaAttr == "string") then
+      lib.warn
+        "luaAttr as string is deprecated since September 2024. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)"
+        lua.pkgs.${normalizeName luaAttr}
+    else
+      luaAttr;
+
+  luaDrv = originalLuaDrv.overrideAttrs (old: {
+    version = attrs.version or old.version;
+    __intentionallyOverridingVersion = true;
+    rockspecVersion = old.rockspecVersion;
+
+    extraConfig = ''
+      -- to create a flat hierarchy
+      lua_modules_path = "lua"
+    '';
+  });
+
+  finalDrv = toVimPlugin (
+    luaDrv.overrideAttrs (
+      old:
+      attrs
+      // {
+        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
+          lua.pkgs.luarocksMoveDataFolder
+        ];
+        version = "${originalLuaDrv.version}-unstable-${old.version}";
+        __intentionallyOverridingVersion = true;
+      }
+    )
+  );
+in
+finalDrv
diff --git a/pkgs/by-name/ne/neovimUtils/package.nix b/pkgs/by-name/ne/neovimUtils/package.nix
new file mode 100644
index 000000000000..b2d384e24396
--- /dev/null
+++ b/pkgs/by-name/ne/neovimUtils/package.nix
@@ -0,0 +1,412 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  callPackage,
+  config,
+  vimUtils,
+  vimPlugins,
+  nodejs,
+  neovim-unwrapped,
+  bundlerEnv,
+  ruby,
+  lua5_1,
+  python3Packages,
+  wrapNeovimUnstable,
+}:
+let
+  lua = lua5_1;
+
+  inherit (vimUtils) toVimPlugin;
+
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
+    map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
+
+  /**
+    accepts a list of normalized plugins and convert them into a vim package
+
+    # Type
+
+    ```
+    normalizedPluginsToVimPackage :: [AttrSet] -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+
+    ```nix
+    normalizedPluginsToVimPackage [ { plugin = vim-fugitive; optional = false'} ]
+    => { start = [ vim-fugitive ]; opt = []; }
+    :::
+  */
+  normalizedPluginsToVimPackage =
+    normalizedPlugins:
+    let
+      pluginsPartitioned = lib.partition (x: x.optional == true) normalizedPlugins;
+    in
+    {
+      start = map (x: x.plugin) pluginsPartitioned.wrong;
+      opt = map (x: x.plugin) pluginsPartitioned.right;
+    };
+
+  /**
+    * Builds a vim package (see ':h packages') with additional info:
+    - the user lua configuration (specified by user)
+    - the advised and advised by nixpkgs in passthru.initLua)
+    - runtime dependencies (specified in plugins' "runtimeDeps")
+    - plugin dependencies (vim plugins, python deps)
+  */
+  makeVimPackageInfo =
+    # a list of neovim plugin derivations, for instance
+    #  [
+    #     {
+    #       plugin   = vimPlugins.grug-far-nvim;
+    #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+    #       optional = false;
+    #     }
+    #     vimPlugins.vim-fugitive
+    #  ]
+    plugins:
+
+    let
+      pluginsNormalized = normalizePlugins plugins;
+
+      vimPackage = normalizedPluginsToVimPackage pluginsNormalized;
+
+      userPluginViml = lib.foldl (
+        acc: p: if p.config != null then acc ++ [ p.config ] else acc
+      ) [ ] pluginsNormalized;
+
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
+      getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
+
+      requiredPlugins = vimUtils.requiredPluginsForPackage vimPackage;
+      pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
+    in
+    {
+      # plugins' python dependencies
+      inherit pluginPython3Packages;
+
+      # viml config set by the user along with the plugin
+      inherit userPluginViml;
+
+      # recommended configuration set in vim plugins ".passthru.initLua"
+      inherit pluginAdvisedLua;
+
+      # A Vim "package", see ':h packages'
+      # You most likely want to use vimPackage as follows:
+      #     packpathDirs.myNeovimPackages = vimPackage;
+      #     finalPackdir = neovimUtils.packDir packpathDirs;
+      inherit vimPackage;
+
+      runtimeDeps =
+        let
+          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+
+    };
+
+  /*
+    returns everything needed for the caller to wrap its own neovim:
+    - the generated content of the future init.vim
+    - the arguments to wrap neovim with
+    The caller is responsible for writing the init.vim and adding it to the wrapped
+    arguments (["-u" writeText "init.vim" GENERATEDRC)]).
+    This makes it possible to write the config anywhere: on a per-project basis
+    .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
+    Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc won't be loaded
+    anymore, $MYVIMRC won't be set etc
+  */
+  makeNeovimConfig =
+    {
+      customRC ? "",
+      customLuaRC ? "",
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
+      ...
+    }@attrs:
+    let
+      luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
+    in
+    attrs
+    // {
+      neovimRcContent = customRC;
+      luaRcContent =
+        if attrs ? luaRcContent then
+          lib.warn "makeNeovimConfig: luaRcContent parameter is deprecated. Please use customLuaRC instead." attrs.luaRcContent
+        else
+          customLuaRC;
+      wrapperArgs = lib.optionals (luaEnv != null) [
+        "--prefix"
+        "LUA_PATH"
+        ";"
+        (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
+        "--prefix"
+        "LUA_CPATH"
+        ";"
+        (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
+      ];
+    };
+
+  # to keep backwards compatibility for people using neovim.override
+  legacyWrapper =
+    neovim:
+    {
+      extraMakeWrapperArgs ? "",
+      # the function you would have passed to python.withPackages
+      extraPythonPackages ? (_: [ ]),
+      # the function you would have passed to python.withPackages
+      withPython3 ? false,
+      extraPython3Packages ? (_: [ ]),
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
+      withNodeJs ? false,
+      withRuby ? false,
+      vimAlias ? false,
+      viAlias ? false,
+      configure ? { },
+      extraName ? "",
+    }:
+    let
+
+      # we convert from the old configure.format to
+      plugins =
+        if builtins.hasAttr "plug" configure then
+          throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
+        else
+          lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or { }));
+      genPlugin =
+        packageName:
+        {
+          start ? [ ],
+          opt ? [ ],
+        }:
+        start
+        ++ (map (p: {
+          plugin = p;
+          optional = true;
+        }) opt);
+
+      res = makeNeovimConfig {
+        inherit withPython3;
+        inherit extraPython3Packages;
+        inherit extraLuaPackages;
+        inherit
+          withNodeJs
+          withRuby
+          viAlias
+          vimAlias
+          ;
+        customRC = configure.customRC or "";
+        customLuaRC = configure.customLuaRC or "";
+        inherit plugins;
+        inherit extraName;
+      };
+    in
+    wrapNeovimUnstable neovim (
+      res
+      // {
+        wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
+        wrapRc = (configure != { });
+      }
+    );
+
+  /*
+    Generate vim.g.<LANG>_host_prog lua rc to setup host providers
+
+    Mapping a boolean argument to a key that tells us whether to add
+        vim.g.<LANG>_host_prog=$out/bin/nvim-<LANG>
+    Or this:
+        let g:loaded_${prog}_provider=0
+    While the latter tells nvim that this provider is not available
+  */
+  generateProviderRc =
+    {
+      withPython3 ? false,
+      withNodeJs ? false,
+      withRuby ? false,
+      # Perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
+      withPerl ? false,
+
+      # so that we can pass the full neovim config while ignoring it
+      ...
+    }:
+    let
+      hostprog_check_table = {
+        node = withNodeJs;
+        python = false;
+        python3 = withPython3;
+        ruby = withRuby;
+        perl = withPerl;
+      };
+
+      genProviderCommand =
+        prog: withProg:
+        if withProg then
+          "vim.g.${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
+        else
+          "vim.g.loaded_${prog}_provider=0";
+
+      hostProviderLua = lib.mapAttrsToList genProviderCommand hostprog_check_table;
+    in
+    lib.concatStringsSep ";" hostProviderLua;
+
+  /*
+    Converts a lua package into a neovim plugin.
+    Does so by installing the lua package with a flat hierarchy of folders
+  */
+  buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {
+    inherit (vimUtils) toVimPlugin;
+    inherit lua;
+  };
+
+  grammarToPlugin =
+    grammar:
+    # If the grammar has already been processed by this function, return it as-is.
+    # This makes the function idempotent and prevents double-wrapping which mangles
+    # the names of the generated parser files.
+    if grammar ? origGrammar then
+      grammar
+    else
+      let
+        name = lib.pipe grammar [
+          lib.getName
+
+          # added in buildGrammar
+          (lib.removeSuffix "-grammar")
+
+          # grammars from tree-sitter.builtGrammars
+          (lib.removePrefix "tree-sitter-")
+          (lib.replaceStrings [ "-" ] [ "_" ])
+        ];
+
+        nvimGrammars = lib.mapAttrsToList (
+          name: value:
+          value.origGrammar
+            or (throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
+        ) vimPlugins.nvim-treesitter.grammarPlugins;
+        isNvimGrammar = x: builtins.elem x nvimGrammars;
+
+        toNvimTreesitterGrammar = makeSetupHook {
+          name = "to-nvim-treesitter-grammar";
+        } ./to-nvim-treesitter-grammar.sh;
+      in
+
+      (toVimPlugin (
+        stdenv.mkDerivation (finalAttrs: {
+          pname = "nvim-treesitter-grammar-${name}";
+          inherit (grammar) version;
+
+          origGrammar = grammar;
+          grammarName = name;
+
+          # Queries for nvim-treesitter's (not just tree-sitter's) officially
+          # supported languages are bundled with nvim-treesitter
+          # Queries from repositories for such languages are incompatible
+          # with nvim's implementation of treesitter.
+          #
+          # We try our best effort to only include queries for niche languages
+          # (there are grammars for them in nixpkgs, but they're in
+          # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
+          # only includes officially supported languages)
+          #
+          # To use grammar for a niche language, users usually do:
+          #   packages.all.start = with final.vimPlugins; [
+          #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
+          #   ]
+          #
+          # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+          installQueries = !isNvimGrammar grammar;
+
+          dontUnpack = true;
+          __structuredAttrs = true;
+
+          nativeBuildInputs = [ toNvimTreesitterGrammar ];
+
+          passthru = grammar.passthru or { } // {
+            isTreesitterGrammar = true;
+          };
+
+          meta = {
+            platforms = lib.platforms.all;
+          }
+          // grammar.meta;
+        })
+      ));
+
+  /*
+    Fork of vimUtils.packDir that additionally generates a propagated-build-inputs-file that
+    can be used by the lua hooks to generate a proper LUA_PATH
+
+    Generates a packpath folder as expected by vim
+       Example:
+       packDir ( {myVimPackage = { start = [ vimPlugins.vim-fugitive ]; opt = []; }; })
+       => "/nix/store/xxxxx-pack-dir"
+  */
+  packDir =
+    packages:
+    let
+      rawPackDir = vimUtils.packDir packages;
+    in
+    rawPackDir.override {
+      postBuild = ''
+        mkdir $out/nix-support
+        for i in $(find -L $out -name propagated-build-inputs ); do
+          cat "$i" >> $out/nix-support/propagated-build-inputs
+        done
+      '';
+    };
+
+in
+stdenv.mkDerivation {
+  pname = "neovimUtils";
+  version = "unstable-2026-03-07";
+
+  dontUnpack = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out
+  '';
+
+  passthru = {
+    inherit
+      makeNeovimConfig
+      makeVimPackageInfo
+      generateProviderRc
+      legacyWrapper
+      grammarToPlugin
+      packDir
+      normalizePlugins
+      normalizedPluginsToVimPackage
+      buildNeovimPlugin
+      ;
+  };
+
+  meta = {
+    description = "Utility functions for building and configuring Neovim in Nixpkgs";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ne/neovimUtils/to-nvim-treesitter-grammar.sh b/pkgs/by-name/ne/neovimUtils/to-nvim-treesitter-grammar.sh
new file mode 100644
index 000000000000..24e8428ef483
--- /dev/null
+++ b/pkgs/by-name/ne/neovimUtils/to-nvim-treesitter-grammar.sh
@@ -0,0 +1,36 @@
+echo "Sourcing to-nvim-treesitter-grammar.sh"
+
+toNvimTreesitterGrammar() {
+    echo "Executing toNvimTreesitterGrammar"
+
+    mkdir -p "$out/parser"
+    ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
+
+    if [ "$installQueries" != 1 ]; then
+        echo "Installing queries is disabled: installQueries=$installQueries"
+        return
+    fi
+
+    echo "Installing queries for $grammarName"
+
+    mkdir -p "$out/queries/$grammarName"
+    if [ -d "$origGrammar/queries/$grammarName" ]; then
+        echo "Moving queries from neovim queries dir"
+        for file in "$origGrammar/queries/$grammarName/"*; do
+            ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+        done
+    else
+        if [ -d "$origGrammar/queries" ]; then
+            echo "Moving queries from standard queries dir"
+
+            for file in "$origGrammar/queries/"*; do
+                ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+            done
+        else
+            echo "Missing queries for $grammarName"
+        fi
+    fi
+}
+
+echo "Using toNvimTreesitterGrammar"
+preDistPhases+=" toNvimTreesitterGrammar"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c096cfd91e4..571c46cce87c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -404,6 +404,7 @@ mapAliases {
   budgie-screensaver = throw "'budgie-screensaver' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
   buildBowerComponents = throw "buildBowerComponents has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   buildGo123Module = throw "Go 1.23 is end-of-life, and 'buildGo123Module' has been removed. Please use a newer builder version."; # Added 2025-08-13
+  buildNeovimPluginFrom2Nix = throw "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin; # converted to throw on 2025-12-30
   buildPlatform = warnAlias "'buildPlatform' has been renamed to/replaced by 'stdenv.buildPlatform'" stdenv.buildPlatform; # Converted to warning 2025-10-28
   buildXenPackage = throw "'buildXenPackage' has been removed as a custom Xen build can now be achieved by simply overriding 'xen'."; # Added 2025-05-12
   bullet-roboschool = throw "'bullet-roboschool' has been removed as its build was broken and it was deprecated with its last update in 2019."; # Added 2025-11-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91b4001307b2..74133faba9d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10769,9 +10769,6 @@ with pkgs;
   wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
   wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
 
-  neovimUtils = callPackage ../applications/editors/neovim/utils.nix {
-    lua = lua5_1;
-  };
   neovim = wrapNeovim neovim-unwrapped { };
 
   virt-top = callPackage ../applications/virtualization/virt-top {
