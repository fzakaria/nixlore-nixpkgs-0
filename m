From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luaPackages.cqueues: support Lua 5.5
Date: Tue, 06 Oct 2026 21:38:34 +0000
Message-ID: <571065.patch.837d61b9ee53@nixpkgs.nixlore.dev>
In-Reply-To: <571065@nixpkgs.nixlore.dev>
References: <571065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571065/commits/837d61b9ee5321be2bf9312aed1dc79bfb0c0503
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cqueues 20261006 builds against Lua 5.5. Widen the Lua range the
override writes into the rockspec, and drop the matching broken marker.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 83844b8c2759..af1aa5af667c 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -117,7 +117,7 @@ in
     __intentionallyOverridingVersion = true;
 
     meta = (old.meta or { }) // {
-      broken = luaOlder "5.1" || luaAtLeast "5.5";
+      broken = luaOlder "5.1";
     };
 
     nativeBuildInputs = old.nativeBuildInputs ++ [
@@ -149,7 +149,7 @@ in
         # 'all' target auto-detects correct Lua version, which is fine for us as
         # we only have the right one available :)
         sed -Ei ''${rockspecFilename} \
-          -e 's|lua == 5.[[:digit:]]|lua >= 5.1, <= 5.4|' \
+          -e 's|lua == 5.[[:digit:]]|lua >= 5.1, <= 5.5|' \
           -e 's|build_target = "[^"]+"|build_target = "all"|' \
           -e 's|version = "[^"]+"|version = "${version}"|'
         specDir=$(dirname ''${rockspecFilename})
