From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luaffi: fix broken marker
Date: Wed, 07 Oct 2026 17:18:02 +0000
Message-ID: <571428.patch.136d8e41f112@nixpkgs.nixlore.dev>
In-Reply-To: <571428@nixpkgs.nixlore.dev>
References: <571428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571428/commits/136d8e41f112db489a03f1951d1a9440111ed765
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The marker allowed Lua 5.1 to 5.3 and blocked 5.5, but it is the other
way around: before 5.5, Lua aligns userdata to 8 bytes on x86_64 while
luaffi's cdata needs 16, so freeing any cdata segfaults. On aarch64,
call.c falls back to the 32-bit x86 call generator, so C calls fault on
every Lua version.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 18ff3379737d..4c74583ad325 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -671,7 +671,8 @@ in
     };
     knownRockspec = with prev.luaffi; "${pname}-${version}.rockspec";
     meta = (old.meta or { }) // {
-      broken = luaOlder "5.1" || luaAtLeast "5.4" || isLuaJIT;
+      broken = luaOlder "5.5" || isLuaJIT;
+      badPlatforms = lib.platforms.aarch64;
     };
   });
 
