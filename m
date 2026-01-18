From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Sun, 18 Jan 2026 23:32:07 +0000
Message-ID: <481464.rc2702856030@nixpkgs.nixlore.dev>
In-Reply-To: <481464.rc2702852996@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.rc2702852996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2702856030
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix

> I think it was added there mistakenly and the author thought it was necessary?

But it uses `wrapProgram` just like `wrapPython`... I also tried this diff:

```diff
diff --git i/pkgs/development/interpreters/lua-5/build-luarocks-package.nix w/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 736c9463521f..d207c56bec27 100644
--- i/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ w/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -3,6 +3,7 @@
   lib,
   lua,
   wrapLua,
+  makeWrapper,
   luarocks_bootstrap,
   writeTextFile,
 
@@ -98,6 +99,7 @@ let
         nativeBuildInputs = [
           lua # for lua.h
           wrapLua
+          makeWrapper
           luarocks_bootstrap
         ];
 
diff --git i/pkgs/development/interpreters/lua-5/wrap-lua.nix w/pkgs/development/interpreters/lua-5/wrap-lua.nix
index 1f074b04425d..a27cb52320d4 100644
--- i/pkgs/development/interpreters/lua-5/wrap-lua.nix
+++ w/pkgs/development/interpreters/lua-5/wrap-lua.nix
@@ -8,7 +8,6 @@
 # imported as wrapLua in lua-packages.nix and passed to build-lua-derivation to be used as buildInput
 makeSetupHook {
   name = "wrap-lua-hook";
-  propagatedBuildInputs = [ makeWrapper ];
   substitutions.executable = lua.interpreter;
   substitutions.lua = lua;
 } ./wrap.sh
diff --git i/pkgs/top-level/lua-packages.nix w/pkgs/top-level/lua-packages.nix
index bc5b3bb649ae..e2a42938108b 100644
--- i/pkgs/top-level/lua-packages.nix
+++ w/pkgs/top-level/lua-packages.nix
@@ -65,9 +65,7 @@ rec {
     ;
 
   # wraps programs in $out/bin with valid LUA_PATH/LUA_CPATH
-  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {
-    inherit (pkgs.buildPackages) makeSetupHook makeWrapper;
-  };
+  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix { };
 
   luarocks_bootstrap = toLuaModule (callPackage ../development/tools/misc/luarocks/default.nix { });
 
```

And it fails to evaluate the attribute mentioned above with the same error.
