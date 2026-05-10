From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/69] luaPackages.luarocks_bootstrap: configure luarocks so it can set LUA_LIBDIR
Date: Sun, 10 May 2026 23:10:40 +0000
Message-ID: <518877.patch.f2c94acdf89f@nixpkgs.nixlore.dev>
In-Reply-To: <518877@nixpkgs.nixlore.dev>
References: <518877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518877/commits/f2c94acdf89f897f6ee94311f1a06119bc40cacd
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luarocks/luarocks/blob/main/docs/creating_a_makefile_that_plays_nice_with_luarocks.md#creating-a-makefile-that-plays-nice-with-luarocks

It cannot set LUA_LIBDIR as it says that it should be able to.

This is because we are not providing the correct configureFlags
https://github.com/luarocks/luarocks/blob/fc402072fca856f05e8ae09799cd6c2a2352dd17/configure#L131
https://github.com/luarocks/luarocks/blob/fc402072fca856f05e8ae09799cd6c2a2352dd17/GNUmakefile#L55
---
 pkgs/development/tools/misc/luarocks/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index 9ad31b6e78cd..7566cf7a5b21 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     if test -n "$lua_inc"; then
         appendToVar configureFlags "--with-lua-include=$lua_inc"
     fi
+    lua_lib="${lua}/lib"
+    if test -d "$lua_inc"; then
+        appendToVar configureFlags "--with-lua-lib=$lua_lib"
+    fi
   '';
 
   nativeBuildInputs = [
