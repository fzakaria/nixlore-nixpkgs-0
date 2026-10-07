From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modsecurity_standalone: use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:02 +0000
Message-ID: <571363.patch.da036d986d2c@nixpkgs.nixlore.dev>
In-Reply-To: <571363@nixpkgs.nixlore.dev>
References: <571363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571363/commits/da036d986d2c4ffa866c615a65eb0ea1a9453772
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input for
the optional Lua support. ModSecurity 2.9.13 added Lua 5.5 handling to
its state creation and detection. Lua support stays disabled by default,
so the default package does not change.

https://github.com/owasp-modsecurity/ModSecurity/pull/3527
https://github.com/owasp-modsecurity/ModSecurity/blob/v2.9.15/build/find_lua.m4

Users who enable luaSupport now run their SecRuleScript and exec scripts
with Lua 5.5 instead of the 5.2 compatibility build, so scripts relying
on removed Lua 5.1 functions such as unpack or loadstring need updating.

Built on x86_64-linux with luaSupport enabled; mod_security2.so links
liblua.so.5.5. Apache httpd 2.4.69 loaded the module with a SecRuleScript
rule that reads ARGS through m.getvar: a matching request returned 403
and logged "ModSecurity rule executed with Lua 5.5", and a non-matching
request returned 200. The default build has no Lua in its closure.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index c33ff3841b16..774b07c0bfb1 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -11,13 +11,13 @@
   aprutil,
   libxml2,
   luaSupport ? false,
-  lua5,
+  lua5_5,
   perl,
   versionCheckHook,
 }:
 
 let
-  luaValue = if luaSupport then lua5 else "no";
+  luaValue = if luaSupport then lua5_5 else "no";
   optional = lib.optional;
 in
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     aprutil
     libxml2
   ]
-  ++ optional luaSupport lua5;
+  ++ optional luaSupport lua5_5;
 
   configureFlags = [
     "--enable-standalone-module"
