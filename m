From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Mon, 19 Jan 2026 03:11:33 +0000
Message-ID: <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
In-Reply-To: <481511@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511/commits/7b9e4c7595832c9e2fa05212888fc2369c50eef1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make `lua` gain `luaOnBuildFor{Build,Host,Target}` and alike attributes.
- wrapLua: correctly substitute build & host lua & luarocks_bootstrap
- Disallow build platform references when using `buildLuarocksPackage`
  in cross building.
---
 .../lua-5/build-luarocks-package.nix           |  8 ++++++++
 .../development/interpreters/lua-5/default.nix |  7 +++++++
 .../interpreters/lua-5/wrap-lua.nix            |  5 ++++-
 pkgs/development/interpreters/lua-5/wrap.sh    | 18 +++++++++++++++++-
 4 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index bc79b674b472..8209abaeced0 100644
--- a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -1,10 +1,12 @@
 # Generic builder for lua packages
 {
   lib,
+  stdenv,
   lua,
   wrapLua,
   luarocks_bootstrap,
   writeTextFile,
+  buildPackages,
 
   # Whether the derivation provides a lua module or not.
   luarocksCheckHook,
@@ -236,6 +238,12 @@ let
           runHook postShell
         '';
 
+        disallowedReferences = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+          buildPackages.bash
+          lua.luaOnBuild
+          lua.luaOnBuild.pkgs.luarocks_bootstrap
+        ];
+
         passthru = {
           inherit lua;
         }
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 1147893e5e43..50843b9a6583 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -90,6 +90,13 @@ let
         inherit packageOverrides;
         self = luaOnBuild;
       };
+      inherit
+        luaOnBuildForBuild
+        luaOnBuildForHost
+        luaOnBuildForTarget
+        luaOnHostForHost
+        luaOnTargetForTarget
+        ;
 
       tests = callPackage ./tests {
         lua = self;
diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
index e1c22c8a785f..94e546bf3125 100644
--- a/pkgs/development/interpreters/lua-5/wrap-lua.nix
+++ b/pkgs/development/interpreters/lua-5/wrap-lua.nix
@@ -9,5 +9,8 @@
 makeSetupHook {
   name = "wrap-lua-hook";
   propagatedBuildInputs = [ makeWrapper ];
-  substitutions.lua = lua;
+  substitutions.luaBuild = lua.luaOnBuildForHost;
+  substitutions.luaHost = lua.luaOnHostForHost;
+  substitutions.luarocksBuild = lua.luaOnBuildForHost.pkgs.luarocks_bootstrap;
+  substitutions.luarocksHost = lua.luaOnHostForHost.pkgs.luarocks_bootstrap;
 } ./wrap.sh
diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
index c939d62e4ec8..47b82279c17c 100644
--- a/pkgs/development/interpreters/lua-5/wrap.sh
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -3,7 +3,7 @@
 # variable is passed in from the buildLuarocksPackage function.
 set -e
 
-source @lua@/nix-support/utils.sh
+source @luaBuild@/nix-support/utils.sh
 
 wrapLuaPrograms() {
   wrapLuaProgramsIn "$out/bin" "$out $luaPath"
@@ -28,6 +28,18 @@ wrapLuaProgramsIn() {
 
   # Find all regular files in the output directory that are executable.
   find "$dir" -type f -perm -0100 -print0 | while read -d "" f; do
+    if head -n1 "$f" | grep -q '#!.*'; then
+        # Cross-compilation hack: exec '/nix/store/...-lua-.../bin/lua' execute
+        # the host lua
+        substituteInPlace "$f" \
+          --replace-fail "@luaBuild@" "@luaHost@"
+        # Build platform's Luarocks writes scripts that reference luarocks
+        # itself in them, so we fix these references to reference the host
+        # platform's luarocks.
+        substituteInPlace "$f" \
+          --replace-fail "@luarocksBuild@" "@luarocksHost@"
+    fi
+
     # wrapProgram creates the executable shell script described
     # above. The script will set LUA_(C)PATH and PATH variables!
     # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
@@ -46,5 +58,9 @@ wrapLuaProgramsIn() {
     # see setup-hooks/make-wrapper.sh
     wrapProgram "${wrapProgramArgs[@]}"
 
+    # Same as above, but now for the wrapper script
+    substituteInPlace "$f" \
+      --replace-fail "@luarocksBuild@" "@luarocksHost@"
+
   done
 }
