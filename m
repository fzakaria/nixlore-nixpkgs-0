From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: 0.2.18 -> 0.3.1
Date: Thu, 22 Oct 2026 00:30:55 +0000
Message-ID: <577137.patch.0a1795b061a1@nixpkgs.nixlore.dev>
In-Reply-To: <577137@nixpkgs.nixlore.dev>
References: <577137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577137/commits/0a1795b061a1104f1fdb21adab172cb95712e4ff
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/meehl/rusty-path-of-building/releases/tag/v0.3.1
---
 .../ru/rusty-path-of-building/package.nix     | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index dc7898a12e9b..1877c5ad928b 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   icoutils,
   luajit,
-  zlib,
+  openssl,
   libxkbcommon,
   vulkan-loader,
   wayland,
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-path-of-building";
-  version = "0.2.18";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "meehl";
     repo = "rusty-path-of-building";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9YHXTUtTJO3GPf+NqASEkxf+a94doBGTjLyYruuxRg4=";
+    hash = "sha256-6ZXJZW/ct9cRhHNr8lBPYnDX49qOGOdjU9TO9DlgiOw=";
   };
 
-  cargoHash = "sha256-8J1tZukp/Cchxj0QireOhu/eZd0N7uZa86XDLTBmHQk=";
+  cargoHash = "sha256-jHCLhrk6bORFQsoKV6MbhK51K69atOBoe97emrSofqI=";
 
   nativeBuildInputs = [
     pkg-config
@@ -38,21 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     luajit
-    luajit.pkgs.lua-curl
-    luajit.pkgs.luautf8
-    luajit.pkgs.luasocket
-
-    # this is weird and vendored and should probably stay that way
-    (luajit.pkgs.buildLuaPackage {
-      pname = "lzip";
-      inherit (finalAttrs) version;
-      src = "${finalAttrs.src}/lua/libs/lzip";
-
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ zlib ];
-      installFlags = [ "LUA_CMOD=$(out)/lib/lua/${luajit.luaversion}" ];
-    })
-
+    openssl
     wayland
   ];
 
@@ -83,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       name = "rusty-path-of-building-1";
       desktopName = "Path of Building";
       comment = "Offline build planner for Path of Exile";
-      exec = "rusty-path-of-building poe1";
+      exec = "rusty-path-of-building poe1 %u";
       terminal = false;
       type = "Application";
       icon = "path-of-building";
@@ -101,7 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       name = "rusty-path-of-building-2";
       desktopName = "Path of Building 2";
       comment = "Offline build planner for Path of Exile 2";
-      exec = "rusty-path-of-building poe2";
+      exec = "rusty-path-of-building poe2 %u";
       terminal = false;
       type = "Application";
       icon = "path-of-building";
@@ -113,6 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "path"
         "exile"
       ];
+      mimeTypes = [ "x-scheme-handler/pob2" ];
     })
   ];
 
