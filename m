From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lua-zlib: unmark broken on Lua 5.4 and newer
Date: Tue, 06 Oct 2026 21:38:28 +0000
Message-ID: <571063.patch.bc59a8468981@nixpkgs.nixlore.dev>
In-Reply-To: <571063@nixpkgs.nixlore.dev>
References: <571063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571063/commits/bc59a8468981caed01d355782e2efa2c68cae174
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The marker was added with lua-zlib 1.2 in 2019, when the upstream
rockspec capped Lua below 5.4. Upstream has since removed that cap and
added Lua 5.5 support, and the packaged 1.4 builds and works on both.

The generated package already rejects Lua older than 5.1, so the
override no longer needs its own meta.

https://github.com/brimworks/lua-zlib/issues/49

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 83844b8c2759..e1a24d18f4c2 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -571,9 +571,6 @@ in
     buildInputs = old.buildInputs ++ [
       zlib.dev
     ];
-    meta = old.meta // {
-      broken = luaOlder "5.1" || luaAtLeast "5.4";
-    };
   });
 
   luacheck = prev.luacheck.overrideAttrs (old: {
