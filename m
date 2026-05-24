From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] luaPackages: fix tomlua sorting
Date: Sun, 24 May 2026 14:37:14 +0000
Message-ID: <523633.patch.22113342ceb6@nixpkgs.nixlore.dev>
In-Reply-To: <523633@nixpkgs.nixlore.dev>
References: <523633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523633/commits/22113342ceb61a9b98cc36203c90ff51cc3476ef
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lua-modules/generated-packages.nix        | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index fdb19c6bc62f..193025bfe136 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6066,72 +6066,72 @@ final: prev: {
     }
   ) { };
 
-  tomlua = callPackage (
+  toml-edit = callPackage (
     {
       buildLuarocksPackage,
       fetchurl,
       fetchzip,
       luaOlder,
+      luarocks-build-rust-mlua,
     }:
     buildLuarocksPackage {
-      pname = "tomlua";
-      version = "1.1.5-1";
+      pname = "toml-edit";
+      version = "0.7.0-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/tomlua-1.1.5-1.rockspec";
-          sha256 = "0xqxlw1pzvy63kw8d98nfh0k9269s4dg90md72m8kfcrj7isrb6m";
+          url = "mirror://luarocks/toml-edit-0.7.0-1.rockspec";
+          sha256 = "174kjw3j6p1q5wxd34929wlm4hsv5s7ma44nccy3l0b52g453afg";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/BirdeeHub/tomlua/archive/v1.1.5.zip";
-        sha256 = "136jxj26dk3jl17dm86ifvfmpfbj0mf6yp2yy6i8g4xxfqs27n9q";
+        url = "https://github.com/lumen-oss/toml-edit.lua/archive/v0.7.0.zip";
+        sha256 = "03wg6mwmj802a5iv4fklz0zwd9slpw9hjzwj5068gf2lihkkwjzh";
       };
 
       disabled = luaOlder "5.1";
+      nativeBuildInputs = [ luarocks-build-rust-mlua ];
 
       meta = {
-        homepage = "https://github.com/BirdeeHub/tomlua";
-        maintainers = [ lib.maintainers.birdee ];
+        homepage = "https://github.com/lumen-oss/toml-edit.lua";
+        maintainers = with lib.maintainers; [ mrcjkb ];
         license = lib.licenses.mit;
-        description = "Speedy toml parsing for lua, implemented in C";
+        description = "TOML Parser + Formatting and Comment-Preserving Editor";
         longDescription = ''
-          Speedy toml parsing for lua, implemented in C
-              for use in hot-path or startup-time parsing of toml files.'';
+          `toml-edit` is a library to parse and edit `.toml` files as if they were lua tables, all while preserving formatting and comments.
+          Based on rust's `toml-edit`.'';
       };
     }
   ) { };
 
-  toml-edit = callPackage (
+  tomlua = callPackage (
     {
       buildLuarocksPackage,
       fetchurl,
       fetchzip,
       luaOlder,
-      luarocks-build-rust-mlua,
     }:
     buildLuarocksPackage {
-      pname = "toml-edit";
-      version = "0.7.0-1";
+      pname = "tomlua";
+      version = "1.1.5-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/toml-edit-0.7.0-1.rockspec";
-          sha256 = "174kjw3j6p1q5wxd34929wlm4hsv5s7ma44nccy3l0b52g453afg";
+          url = "mirror://luarocks/tomlua-1.1.5-1.rockspec";
+          sha256 = "0xqxlw1pzvy63kw8d98nfh0k9269s4dg90md72m8kfcrj7isrb6m";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/lumen-oss/toml-edit.lua/archive/v0.7.0.zip";
-        sha256 = "03wg6mwmj802a5iv4fklz0zwd9slpw9hjzwj5068gf2lihkkwjzh";
+        url = "https://github.com/BirdeeHub/tomlua/archive/v1.1.5.zip";
+        sha256 = "136jxj26dk3jl17dm86ifvfmpfbj0mf6yp2yy6i8g4xxfqs27n9q";
       };
 
       disabled = luaOlder "5.1";
-      nativeBuildInputs = [ luarocks-build-rust-mlua ];
 
       meta = {
-        homepage = "https://github.com/lumen-oss/toml-edit.lua";
-        maintainers = with lib.maintainers; [ mrcjkb ];
+        homepage = "https://github.com/BirdeeHub/tomlua";
+        maintainers = [ lib.maintainers.birdee ];
         license = lib.licenses.mit;
-        description = "TOML Parser + Formatting and Comment-Preserving Editor";
+        description = "Speedy toml parsing for lua, implemented in C";
         longDescription = ''
-          `toml-edit` is a library to parse and edit `.toml` files as if they were lua tables, all while preserving formatting and comments.
-          Based on rust's `toml-edit`.'';
+          Speedy toml parsing for lua, implemented in C
+              for use in hot-path or startup-time parsing of toml files.'';
       };
     }
   ) { };
