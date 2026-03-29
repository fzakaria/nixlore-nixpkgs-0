From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-nix: mark broken for Lua 5.5
Date: Sun, 29 Mar 2026 14:45:43 +0000
Message-ID: <504707.patch.ac05d0fe32e7@nixpkgs.nixlore.dev>
In-Reply-To: <504707@nixpkgs.nixlore.dev>
References: <504707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504707/commits/ac05d0fe32e7977bf653b382ba8b7eca68dce204
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luarocks-nix is based on upstream luarocks 3.11.0, which predates
Lua 5.5 support. Lua 5.5 makes for-loop variables const, breaking
luarocks source code throughout (e.g. core/util.lua reassigns loop
variable `k`). Upstream luarocks 3.13.0 has the fixes, but the
nix-community fork has not been rebased yet.
---
 pkgs/development/tools/misc/luarocks/luarocks-nix.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index c0f2213da657..9359ae310a15 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  lua,
   luarocks_bootstrap,
   fetchFromGitHub,
   unstableGitUpdater,
@@ -42,5 +44,10 @@ luarocks_bootstrap.overrideAttrs (old: {
       platforms
       ;
     mainProgram = "luarocks";
+    # luarocks-nix is based on upstream 3.11.0, which predates Lua 5.5 support;
+    # Lua 5.5 makes for-loop variables const, breaking luarocks source code
+    # throughout (e.g. luarocks/core/util.lua:96). Upstream luarocks 3.13.0 has
+    # the fixes, but the nix-community fork has not been rebased yet.
+    broken = lib.versionAtLeast lua.luaversion "5.5";
   };
 })
