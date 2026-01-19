From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Mon, 19 Jan 2026 00:24:28 +0000
Message-ID: <481464.rc2702900197@nixpkgs.nixlore.dev>
In-Reply-To: <481464.rc2702852996@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.rc2702852996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2702900197
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix

> `propagatedBuildInputs = [ pkgsBuildTarget.makeWrapper ];` gets us what we want, cross shebangs.

That's progress, but I'm puzzled as to why is this so different then `wrapPython`. Also, I suspect that if a package that uses `wrapLua` will be needed as a native build input, it will use the target runtimeShell, but I cannot think of such a package to test this theory.

Also, I noticed that in the example of `pkgsCross.armv7l-hf-multiplatform.lua5_4.pkgs.cjson`, I see in the wrapped executables a reference to the Lua interpreter `/nix/store/lxmqg8wzvx8wgyays1ab663ijwgx2xnm-lua-5.4.7/bin/lua` that seems to belong to the build platform and not the host platform. It can be reproduced with:

```diff
diff --git i/pkgs/development/interpreters/lua-5/build-luarocks-package.nix w/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 736c9463521f..d75d70e464e7 100644
--- i/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ w/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -1,6 +1,7 @@
 # Generic builder for lua packages
 {
   lib,
+  stdenv,
   lua,
   wrapLua,
   luarocks_bootstrap,
@@ -239,6 +240,10 @@ let
           runHook postShell
         '';
 
+        disallowedReferences = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+          lua.luaOnBuild
+        ];
+
         passthru = {
           inherit lua;
         }
```
