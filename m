From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua{54,Jit}Packages.lua-pam: mark as broken
Date: Tue, 22 Jul 2025 06:28:12 +0000
Message-ID: <427364.patch.373b41e152ff@nixpkgs.nixlore.dev>
In-Reply-To: <427364@nixpkgs.nixlore.dev>
References: <427364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427364/commits/373b41e152ff81bfd4b4bfa5ada79c5ebe5869f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the roll-your-own-broken-attribute that `disabled` was. The
advantage of `meta.broken`: It can be caught and properly handled by CI,
while the custom `throw` can not.

(cherry picked from commit 236cf1200e7870aa589405d2c8437de74437e565)
---
 .../lua-modules/generic/default.nix           | 36 +++++++++----------
 pkgs/top-level/lua-packages.nix               |  7 ++--
 2 files changed, 18 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 565852bb0812..0a3275e49bdc 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -5,31 +5,27 @@
 }:
 
 {
-  disabled ? false,
   propagatedBuildInputs ? [ ],
   makeFlags ? [ ],
   ...
 }@attrs:
 
-if disabled then
-  throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
-else
-  toLuaModule (
-    lua.stdenv.mkDerivation (
-      attrs
-      // {
-        name = "lua${lua.luaversion}-" + attrs.pname + "-" + attrs.version;
+toLuaModule (
+  lua.stdenv.mkDerivation (
+    attrs
+    // {
+      name = "lua${lua.luaversion}-" + attrs.pname + "-" + attrs.version;
 
-        makeFlags = [
-          "PREFIX=$(out)"
-          "LUA_INC=-I${lua}/include"
-          "LUA_LIBDIR=$(out)/lib/lua/${lua.luaversion}"
-          "LUA_VERSION=${lua.luaversion}"
-        ] ++ makeFlags;
+      makeFlags = [
+        "PREFIX=$(out)"
+        "LUA_INC=-I${lua}/include"
+        "LUA_LIBDIR=$(out)/lib/lua/${lua.luaversion}"
+        "LUA_VERSION=${lua.luaversion}"
+      ] ++ makeFlags;
 
-        propagatedBuildInputs = propagatedBuildInputs ++ [
-          lua # propagate it for its setup-hook
-        ];
-      }
-    )
+      propagatedBuildInputs = propagatedBuildInputs ++ [
+        lua # propagate it for its setup-hook
+      ];
+    }
   )
+)
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 1cd461efa91f..477e51215339 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -121,8 +121,6 @@ rec {
     buildLuaPackage rec {
       pname = "lua-pam";
       version = "unstable-2015-07-03";
-      # Needed for `disabled`, overridden in buildLuaPackage
-      name = "${pname}-${version}";
 
       src = fetchFromGitHub {
         owner = "devurandom";
@@ -147,10 +145,9 @@ rec {
         runHook postInstall
       '';
 
-      # The package does not build with lua 5.4 or luaJIT
-      disabled = luaAtLeast "5.4" || isLuaJIT;
-
       meta = with lib; {
+        # The package does not build with lua 5.4 or luaJIT
+        broken = luaAtLeast "5.4" || isLuaJIT;
         description = "Lua module for PAM authentication";
         homepage = "https://github.com/devurandom/lua-pam";
         license = licenses.mit;
