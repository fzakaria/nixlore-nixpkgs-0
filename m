From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corsix-th: use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:52 +0000
Message-ID: <571365.patch.f02dacde8610@nixpkgs.nixlore.dev>
In-Reply-To: <571365@nixpkgs.nixlore.dev>
References: <571365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571365/commits/f02dacde861049ed6884722b0d91aa8acce84fa1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input.
CorsixTH 0.70.0 added Lua 5.5 support, including the runtime version
check in CorsixTH.lua, and its CMake build has no upper version bound.
The bundled Lua modules come from the matching Lua 5.5 package set.

https://github.com/CorsixTH/CorsixTH/pull/3184
https://github.com/CorsixTH/CorsixTH/blob/v0.70.1/CorsixTH/CorsixTH.lua#L76

Built on x86_64-linux; the binary links liblua.so.5.5 and the wrapper
points LUA_PATH and LUA_CPATH at the 5.5 module directories. Upstream's
busted suite in CorsixTH/Luatest passed 63 tests under Lua 5.5. Started
under Xvfb without game data, the game log reports "Lua 5.5 run with api
version 2717" and the OpenGL renderer, matching the 0.69.2 baseline's
behavior on Lua 5.2. lfs and lpeg were also loaded and exercised from
the installed binary's interpreter.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/corsix-th/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index c5320ceada34..c8753306e57d 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -8,7 +8,7 @@
   ffmpeg,
   freetype,
   libpng,
-  lua5_2_compat,
+  lua5_5,
   makeWrapper,
   SDL2,
   SDL2_mixer,
@@ -17,10 +17,10 @@
   # Update
   nix-update-script,
 }:
+
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
   version = "0.70.1";
