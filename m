From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_5_compat: enable compatibility option
Date: Sun, 04 Oct 2026 01:37:36 +0000
Message-ID: <570018.patch.7f17f215b554@nixpkgs.nixlore.dev>
In-Reply-To: <570018@nixpkgs.nixlore.dev>
References: <570018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570018/commits/7f17f215b55459b61a5caa65410fed1fe3f7fdc9
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LUA_COMPAT_5_3 macro was removed from Lua 5.5, but the
LUA_COMPAT_MATHLIB option still remains available. Before there was no
difference between lua5_5 and lua5_5_compat -- now lua5_5_compat
includes the removed math functions like math.tanh.
---
 pkgs/development/interpreters/lua-5/interpreter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index c7cc52a75a5e..16e83c496f80 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -55,8 +55,10 @@ stdenv.mkDerivation (
         " -DLUA_COMPAT_ALL"
       else if (lib.versionOlder self.luaversion "5.4") then
         " -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2"
+      else if (lib.versionOlder self.luaversion "5.5") then
+        " -DLUA_COMPAT_5_3"
       else
-        " -DLUA_COMPAT_5_3";
+        " -DLUA_COMPAT_MATHLIB";
   in
 
   {
