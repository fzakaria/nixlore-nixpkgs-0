From: "es-sai-fi" <athousandheavenlycats@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vis: use Lua 5.5
Date: Sat, 03 Oct 2026 20:55:04 +0000
Message-ID: <569960.patch.26b9fc0d3ecb@nixpkgs.nixlore.dev>
In-Reply-To: <569960@nixpkgs.nixlore.dev>
References: <569960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569960/commits/26b9fc0d3ecba1b577934892041fd0c4b76b1f43
X-GitHub-Login: es-sai-fi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vis/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vis/package.nix b/pkgs/by-name/vi/vis/package.nix
index 1eccbaf3a2df..9190de449a75 100644
--- a/pkgs/by-name/vi/vis/package.nix
+++ b/pkgs/by-name/vi/vis/package.nix
@@ -7,18 +7,16 @@
   copyDesktopItems,
   makeDesktopItem,
   ncurses,
-  libtermkey,
-  lua5_2_compat,
+  lua5_5,
   tre,
   acl,
   libselinux,
 }:
 
 let
-  lua = lua5_2_compat;
-  luaEnv = lua.withPackages (ps: [ ps.lpeg ]);
+  luaEnv = lua5_5.withPackages (ps: [ ps.lpeg ]);
 in
-stdenv.mkDerivation (finalAttrs:{
+stdenv.mkDerivation (finalAttrs: {
   pname = "vis";
   version = "0.9-unstable-2026-10-03";
 
@@ -50,8 +48,8 @@ stdenv.mkDerivation (finalAttrs:{
 
   postInstall = ''
     wrapProgram $out/bin/vis \
-      --prefix LUA_CPATH ';' "${lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv}" \
-      --prefix LUA_PATH ';' "${lua.pkgs.luaLib.genLuaPathAbsStr luaEnv}" \
+      --prefix LUA_CPATH ';' "${lua5_5.pkgs.luaLib.genLuaCPathAbsStr luaEnv}" \
+      --prefix LUA_PATH ';' "${lua5_5.pkgs.luaLib.genLuaPathAbsStr luaEnv}" \
       --prefix VIS_PATH : "\$HOME/.config:$out/share/vis"
   '';
 
