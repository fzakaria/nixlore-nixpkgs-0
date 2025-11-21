From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luaPackages: sort overrides
Date: Fri, 21 Nov 2025 21:30:17 +0000
Message-ID: <463867.patch.3dd668cfa18c@nixpkgs.nixlore.dev>
In-Reply-To: <463867@nixpkgs.nixlore.dev>
References: <463867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463867/commits/3dd668cfa18c5011f9739165eacb1099ad6c7b57
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 295 +++++++++++----------
 1 file changed, 148 insertions(+), 147 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 979cafdd18c7..f98e74e581a3 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -72,6 +72,12 @@ let
     ;
 in
 {
+  # keep-sorted start block=yes case=no newline_separated=yes
+  # lua-resty-session =  prev.lua-resty-session.overrideAttrs (oa: {
+  #   # lua_pack and lua-ffi-zlib are unpackaged, causing this package to not evaluate
+  #   meta.broken = true;
+  # });
+
   argparse = prev.argparse.overrideAttrs (oa: {
 
     doCheck = true;
@@ -84,9 +90,7 @@ in
       runHook postCheck
     '';
   });
-  ##########################################3
-  #### manual fixes for generated packages
-  ##########################################3
+
   busted = prev.busted.overrideAttrs (oa: {
     nativeBuildInputs = oa.nativeBuildInputs ++ [
       installShellFiles
@@ -102,6 +106,8 @@ in
     '';
   });
 
+  cjson = prev.lua-cjson;
+
   cqueues = prev.cqueues.overrideAttrs (oa: {
     # Parse out a version number without the Lua version inserted
     version =
@@ -193,11 +199,11 @@ in
     '';
   };
 
-  # Until https://github.com/swarn/fzy-lua/pull/8 is merged,
-  # we have to invoke busted manually
   fzy = prev.fzy.overrideAttrs (oa: {
     doCheck = true;
     nativeCheckInputs = [ final.busted ];
+    # Until https://github.com/swarn/fzy-lua/pull/8 is merged,
+    # we have to invoke busted manually
     checkPhase = ''
       busted
     '';
@@ -237,6 +243,20 @@ in
 
   };
 
+  haskell-tools-nvim = prev.haskell-tools-nvim.overrideAttrs (oa: {
+    doCheck = lua.luaversion == "5.1";
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+      writableTmpDirAsHomeHook
+    ];
+    checkPhase = ''
+      runHook preCheck
+      busted --lua=nlua
+      runHook postCheck
+    '';
+  });
+
   http = prev.http.overrideAttrs (oa: {
     /*
       TODO: separate docs derivation? (pandoc is heavy)
@@ -265,25 +285,6 @@ in
     ];
   });
 
-  ljsyscall = prev.ljsyscall.overrideAttrs (oa: rec {
-    version = "unstable-20180515";
-    # package hasn't seen any release for a long time
-    src = fetchFromGitHub {
-      owner = "justincormack";
-      repo = "ljsyscall";
-      rev = "e587f8c55aad3955dddab3a4fa6c1968037b5c6e";
-      sha256 = "06v52agqyziwnbp2my3r7liv245ddmb217zmyqakh0ldjdsr8lz4";
-    };
-    knownRockspec = "rockspec/ljsyscall-scm-1.rockspec";
-    # actually library works fine with lua 5.2
-    preConfigure = ''
-      sed -i 's/lua == 5.1/lua >= 5.1, < 5.3/' ${knownRockspec}
-    '';
-    meta.broken = luaOlder "5.1" || luaAtLeast "5.3";
-
-    propagatedBuildInputs = oa.propagatedBuildInputs ++ lib.optional (!isLuaJIT) final.luaffi;
-  });
-
   lgi = prev.lgi.overrideAttrs (oa: {
     nativeBuildInputs = oa.nativeBuildInputs ++ [
       pkg-config
@@ -324,6 +325,25 @@ in
     meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
   });
 
+  ljsyscall = prev.ljsyscall.overrideAttrs (oa: rec {
+    version = "unstable-20180515";
+    # package hasn't seen any release for a long time
+    src = fetchFromGitHub {
+      owner = "justincormack";
+      repo = "ljsyscall";
+      rev = "e587f8c55aad3955dddab3a4fa6c1968037b5c6e";
+      sha256 = "06v52agqyziwnbp2my3r7liv245ddmb217zmyqakh0ldjdsr8lz4";
+    };
+    knownRockspec = "rockspec/ljsyscall-scm-1.rockspec";
+    # actually library works fine with lua 5.2
+    preConfigure = ''
+      sed -i 's/lua == 5.1/lua >= 5.1, < 5.3/' ${knownRockspec}
+    '';
+    meta.broken = luaOlder "5.1" || luaAtLeast "5.3";
+
+    propagatedBuildInputs = oa.propagatedBuildInputs ++ lib.optional (!isLuaJIT) final.luaffi;
+  });
+
   llscheck = prev.llscheck.overrideAttrs (oa: {
     propagatedBuildInputs = oa.propagatedBuildInputs ++ [ lua-language-server ];
   });
@@ -413,12 +433,6 @@ in
     ];
   });
 
-  luacheck = prev.luacheck.overrideAttrs (oa: {
-    meta = oa.meta // {
-      mainProgram = "luacheck";
-    };
-  });
-
   lua-curl = prev.lua-curl.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       curl.dev
@@ -449,6 +463,33 @@ in
     };
   });
 
+  lua-rtoml = prev.lua-rtoml.overrideAttrs (oa: {
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      src = oa.src;
+      hash = "sha256-7mFn4dLgaxfAxtPFCc3VzcBx2HuywcZTYqCGTbaGS0k=";
+    };
+
+    propagatedBuildInputs = oa.propagatedBuildInputs ++ [
+      cargo
+      rustPlatform.cargoSetupHook
+    ];
+
+    # ld: symbol(s) not found for architecture arm64
+    # clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
+    meta.broken = stdenv.hostPlatform.isDarwin;
+  });
+
+  lua-subprocess = prev.lua-subprocess.overrideAttrs (oa: {
+    meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
+  });
+
+  lua-yajl = prev.lua-yajl.overrideAttrs (oa: {
+    buildInputs = oa.buildInputs ++ [
+      yajl
+    ];
+  });
+
   lua-zlib = prev.lua-zlib.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       zlib.dev
@@ -458,6 +499,12 @@ in
     };
   });
 
+  luacheck = prev.luacheck.overrideAttrs (oa: {
+    meta = oa.meta // {
+      mainProgram = "luacheck";
+    };
+  });
+
   luadbi-mysql = prev.luadbi-mysql.overrideAttrs (oa: {
 
     luarocksConfig = lib.recursiveUpdate oa.luarocksConfig {
@@ -509,9 +556,10 @@ in
     ];
   });
 
-  # TODO Somehow automatically amend buildInputs for things that need luaffi
-  # but are in luajitPackages?
   luaffi = prev.luaffi.overrideAttrs (oa: {
+    # TODO Somehow automatically amend buildInputs for things that need luaffi
+    # but are in luajitPackages?
+
     # The packaged .src.rock version is pretty old, and doesn't work with Lua 5.3
     src = fetchFromGitHub {
       owner = "facebook";
@@ -589,8 +637,8 @@ in
     '';
   });
 
-  # As a nix user, use this derivation instead of "luarocks_bootstrap"
   luarocks = prev.luarocks.overrideAttrs (oa: {
+    # As a nix user, use this derivation instead of "luarocks_bootstrap"
 
     nativeBuildInputs = oa.nativeBuildInputs ++ [
       installShellFiles
@@ -653,23 +701,6 @@ in
     }
   );
 
-  luazip = prev.luazip.overrideAttrs (oa: {
-    buildInputs = oa.buildInputs ++ [
-      zziplib
-    ];
-  });
-
-  # lua-resty-session =  prev.lua-resty-session.overrideAttrs (oa: {
-  #   # lua_pack and lua-ffi-zlib are unpackaged, causing this package to not evaluate
-  #   meta.broken = true;
-  # });
-
-  lua-yajl = prev.lua-yajl.overrideAttrs (oa: {
-    buildInputs = oa.buildInputs ++ [
-      yajl
-    ];
-  });
-
   luaunbound = prev.luaunbound.overrideAttrs (oa: {
     externalDeps = [
       {
@@ -679,25 +710,10 @@ in
     ];
   });
 
-  lua-subprocess = prev.lua-subprocess.overrideAttrs (oa: {
-    meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
-  });
-
-  lua-rtoml = prev.lua-rtoml.overrideAttrs (oa: {
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      src = oa.src;
-      hash = "sha256-7mFn4dLgaxfAxtPFCc3VzcBx2HuywcZTYqCGTbaGS0k=";
-    };
-
-    propagatedBuildInputs = oa.propagatedBuildInputs ++ [
-      cargo
-      rustPlatform.cargoSetupHook
+  luazip = prev.luazip.overrideAttrs (oa: {
+    buildInputs = oa.buildInputs ++ [
+      zziplib
     ];
-
-    # ld: symbol(s) not found for architecture arm64
-    # clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-    meta.broken = stdenv.hostPlatform.isDarwin;
   });
 
   lush-nvim = prev.lush-nvim.overrideAttrs {
@@ -735,6 +751,12 @@ in
 
   lux-lua = final.callPackage ./lux-lua.nix { inherit lua; };
 
+  lyaml = prev.lyaml.overrideAttrs (oa: {
+    buildInputs = [
+      libyaml
+    ];
+  });
+
   lz-n = prev.lz-n.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
     nativeCheckInputs = [
@@ -779,6 +801,44 @@ in
     '';
   });
 
+  magick = prev.magick.overrideAttrs (oa: {
+    buildInputs = oa.buildInputs ++ [
+      imagemagick
+    ];
+
+    # Fix MagickWand not being found in the pkg-config search path
+    patches = [
+      ./magick.patch
+    ];
+
+    postPatch = ''
+      substituteInPlace magick/wand/lib.lua \
+        --replace @nix_wand@ ${imagemagick}/lib/libMagickWand-7.Q16HDRI${stdenv.hostPlatform.extensions.sharedLibrary}
+    '';
+
+    # Requires ffi
+    meta.broken = !isLuaJIT;
+  });
+
+  mpack = prev.mpack.overrideAttrs (drv: {
+    buildInputs = (drv.buildInputs or [ ]) ++ [ libmpack ];
+    env = {
+      # the rockspec doesn't use the makefile so you may need to export more flags
+      USE_SYSTEM_LUA = "yes";
+      USE_SYSTEM_MPACK = "yes";
+    };
+  });
+
+  neorg = prev.neorg.overrideAttrs (oa: {
+    # Relax dependencies
+    postConfigure = ''
+      substituteInPlace ''${rockspecFilename} \
+        --replace-fail "'nvim-nio ~> 1.7'," "'nvim-nio >= 1.7'," \
+        --replace-fail "'plenary.nvim == 0.1.4'," "'plenary.nvim'," \
+        --replace-fail "'nui.nvim == 0.3.0'," "'nui.nvim',"
+    '';
+  });
+
   neotest = prev.neotest.overrideAttrs (oa: {
     doCheck = stdenv.hostPlatform.isLinux;
     nativeCheckInputs = oa.nativeCheckInputs ++ [
@@ -804,28 +864,13 @@ in
     '';
   });
 
-  haskell-tools-nvim = prev.haskell-tools-nvim.overrideAttrs (oa: {
-    doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [
-      final.nlua
-      final.busted
-      writableTmpDirAsHomeHook
-    ];
-    checkPhase = ''
-      runHook preCheck
-      busted --lua=nlua
-      runHook postCheck
-    '';
-  });
+  nlua = prev.nlua.overrideAttrs (oa: {
 
-  neorg = prev.neorg.overrideAttrs (oa: {
-    # Relax dependencies
-    postConfigure = ''
-      substituteInPlace ''${rockspecFilename} \
-        --replace-fail "'nvim-nio ~> 1.7'," "'nvim-nio >= 1.7'," \
-        --replace-fail "'plenary.nvim == 0.1.4'," "'plenary.nvim'," \
-        --replace-fail "'nui.nvim == 0.3.0'," "'nui.nvim',"
+    # patchShebang removes the nvim in nlua's shebang so we hardcode one
+    postFixup = ''
+      sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
     '';
+    dontPatchShebangs = true;
   });
 
   nvim-nio = prev.nvim-nio.overrideAttrs (oa: {
@@ -844,6 +889,19 @@ in
     '';
   });
 
+  orgmode = prev.orgmode.overrideAttrs (oa: {
+    # Patch in tree-sitter-orgmode dependency
+    postPatch = ''
+      substituteInPlace lua/orgmode/config/init.lua \
+        --replace-fail \
+        "require('orgmode.utils.treesitter.install').install()" \
+        "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)" \
+        --replace-fail \
+        "require('orgmode.utils.treesitter.install').reinstall()" \
+        "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
+    '';
+  });
+
   plenary-nvim = prev.plenary-nvim.overrideAttrs (oa: {
     postPatch = ''
       sed -Ei lua/plenary/curl.lua \
@@ -870,49 +928,6 @@ in
     '';
   });
 
-  lyaml = prev.lyaml.overrideAttrs (oa: {
-    buildInputs = [
-      libyaml
-    ];
-  });
-
-  magick = prev.magick.overrideAttrs (oa: {
-    buildInputs = oa.buildInputs ++ [
-      imagemagick
-    ];
-
-    # Fix MagickWand not being found in the pkg-config search path
-    patches = [
-      ./magick.patch
-    ];
-
-    postPatch = ''
-      substituteInPlace magick/wand/lib.lua \
-        --replace @nix_wand@ ${imagemagick}/lib/libMagickWand-7.Q16HDRI${stdenv.hostPlatform.extensions.sharedLibrary}
-    '';
-
-    # Requires ffi
-    meta.broken = !isLuaJIT;
-  });
-
-  mpack = prev.mpack.overrideAttrs (drv: {
-    buildInputs = (drv.buildInputs or [ ]) ++ [ libmpack ];
-    env = {
-      # the rockspec doesn't use the makefile so you may need to export more flags
-      USE_SYSTEM_LUA = "yes";
-      USE_SYSTEM_MPACK = "yes";
-    };
-  });
-
-  nlua = prev.nlua.overrideAttrs (oa: {
-
-    # patchShebang removes the nvim in nlua's shebang so we hardcode one
-    postFixup = ''
-      sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
-    '';
-    dontPatchShebangs = true;
-  });
-
   psl = prev.psl.overrideAttrs (drv: {
     buildInputs = drv.buildInputs or [ ] ++ [ libpsl ];
 
@@ -929,7 +944,6 @@ in
     '';
   });
 
-  # upstream broken, can't be generated, so moved out from the generated set
   readline = final.callPackage (
     {
       buildLuarocksPackage,
@@ -939,6 +953,7 @@ in
       lua,
       luaposix,
     }:
+    # upstream broken, can't be generated, so moved out from the generated set
     buildLuarocksPackage {
       pname = "readline";
       version = "3.2-0";
@@ -1140,19 +1155,6 @@ in
       ];
   });
 
-  orgmode = prev.orgmode.overrideAttrs (oa: {
-    # Patch in tree-sitter-orgmode dependency
-    postPatch = ''
-      substituteInPlace lua/orgmode/config/init.lua \
-        --replace-fail \
-        "require('orgmode.utils.treesitter.install').install()" \
-        "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)" \
-        --replace-fail \
-        "require('orgmode.utils.treesitter.install').reinstall()" \
-        "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
-    '';
-  });
-
   tree-sitter-orgmode = prev.tree-sitter-orgmode.overrideAttrs (oa: {
     propagatedBuildInputs =
       let
@@ -1181,6 +1183,5 @@ in
     '';
   });
 
-  # aliases
-  cjson = prev.lua-cjson;
+  # keep-sorted end
 }
