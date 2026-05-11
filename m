From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 16:00:47 +0000
Message-ID: <518885.c4422406131@nixpkgs.nixlore.dev>
In-Reply-To: <518885@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#issuecomment-4422406131
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did build plenary and busted and many other core things before it crashed yeah

And I can build them on their own fine
```
❯ nix build .\#luajit.pkgs.busted
waiting for another Nix process to finish fetching input 'git+file:///home/birdee/Projects/nixpkgs'...
error (ignored): SQLite database '/home/birdee/.cache/nix/eval-cache-v6/82098a1e11b3f85d4ce8289c613896cf263784cf1f72e4c31e6f974dcdb2a916.sqlite' is busy

❯ ./result/bin/busted

0 successes / 0 failures / 2 errors / 0 pending : 0.000008 seconds

Error → Cannot find file or directory: spec

Error → No test files found matching Lua pattern: _spec

❯ nix build .\#luajit.pkgs.luv
waiting for another Nix process to finish fetching input 'git+file:///home/birdee/Projects/nixpkgs'...

❯ l ./result/lib/lua/5.1/luv.so

.r-xr-xr-x root root 236 KB Wed Dec 31 16:00:01 1969  ./result/lib/lua/5.1/luv.so

❯ nix build .\#lua5_5.pkgs.luv
waiting for another Nix process to finish fetching input 'git+file:///home/birdee/Projects/nixpkgs'...

❯ l ./result/lib/lua/5.5/luv.so
.r-xr-xr-x root root 233 KB Wed Dec 31 16:00:01 1969  ./result/lib/lua/5.5/luv.so

❯ nix build .\#lua5_5.pkgs.cjson
waiting for another Nix process to finish fetching input 'git+file:///home/birdee/Projects/nixpkgs'...

❯ ./result/bin/lua2json <<<'{ hi = "hello" }'
{"hi":"hello"}

❯ git diff HEAD~1 HEAD
diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index 9ad31b6e78cd..10a1ff3b4699 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     if test -n "$lua_inc"; then
         appendToVar configureFlags "--with-lua-include=$lua_inc"
     fi
+    lua_lib="${lua}/lib"
+    if test -d "$lua_lib"; then
+        appendToVar configureFlags "--with-lua-lib=$lua_lib"
+    fi
   '';

   nativeBuildInputs = [
```
1 moment while I test a rust-mlua one

Edit: Success!
```
❯ nix build .\#lua5_5.pkgs.toml-edit
waiting for another Nix process to finish fetching input 'git+file:///home/birdee/Projects/nixpkgs'...

❯ l ./result/lib/lua/5.5/toml_edit.so
.r-xr-xr-x root root 1.4 MB Wed Dec 31 16:00:01 1969  ./result/lib/lua/5.5/toml_edit.so
```
And thank you I had never heard of the community builders before now!
