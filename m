From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luaposix: propagate bit32 only on Lua 5.1
Date: Sat, 10 Oct 2026 04:10:04 +0000
Message-ID: <572340.patch.27104fb120f6@nixpkgs.nixlore.dev>
In-Reply-To: <572340@nixpkgs.nixlore.dev>
References: <572340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572340/commits/27104fb120f679b181438497be9c9e295408722f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rockspec only depends on bit32 on Lua 5.1: 5.2 ships it, and 5.3+
use luaposix's native bitwise module. bit32 is capped below 5.5, so
propagating it everywhere would keep luaposix broken on 5.5 even after
luaposix/luaposix#402 is released.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 18ff3379737d..2799a6cca6d1 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -732,9 +732,8 @@ in
         dep = libxcrypt;
       }
     ];
-    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [
-      final.bit32
-    ];
+    propagatedBuildInputs =
+      (old.propagatedBuildInputs or [ ]) ++ lib.optionals (luaOlder "5.2") [ final.bit32 ];
   });
 
   luaprompt = prev.luaprompt.overrideAttrs (old: {
