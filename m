From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] luaPackages.luadbi: support Lua 5.5
Date: Sat, 10 Oct 2026 04:10:01 +0000
Message-ID: <572339.patch.3a0291710517@nixpkgs.nixlore.dev>
In-Reply-To: <572339@nixpkgs.nixlore.dev>
References: <572339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572339/commits/3a0291710517c5c97020b19c85ad68199f0f35ab
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.7.5-1 rockspec on LuaRocks caps Lua below 5.5, but the code works
on 5.5 unchanged. Add a helper that raises the bound, for use until
LuaRocks has rockspecs that allow 5.5.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 18ff3379737d..2a4a9841dfdd 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -74,6 +74,17 @@ let
     lua
     isLuaJIT
     ;
+
+  # Only for modules tested on 5.5; drop once LuaRocks has a rockspec allowing it.
+  allowLua55 = old: {
+    meta = (old.meta or { }) // {
+      broken = false;
+    };
+    postConfigure = (old.postConfigure or "") + ''
+      substituteInPlace "$rockspecFilename" \
+        --replace-fail 'lua >= 5.1, < 5.5' 'lua >= 5.1, <= 5.5'
+    '';
+  };
 in
 {
   # keep-sorted start block=yes case=no newline_separated=yes
@@ -605,6 +616,8 @@ in
     '';
   });
 
+  luadbi = prev.luadbi.overrideAttrs allowLua55;
+
   luadbi-mysql = prev.luadbi-mysql.overrideAttrs (old: {
 
     luarocksConfig = lib.recursiveUpdate old.luarocksConfig {
