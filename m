From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luaPackages.luadbi-mysql: support Lua 5.5
Date: Sat, 10 Oct 2026 04:10:02 +0000
Message-ID: <572339.patch.2035ff7033f3@nixpkgs.nixlore.dev>
In-Reply-To: <572339@nixpkgs.nixlore.dev>
References: <572339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572339/commits/2035ff7033f3b564caf76e6286ba0814a53a7e47
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like luadbi, the 0.7.5-1 rockspec caps Lua below 5.5, but the driver
works on 5.5 unchanged.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 2a4a9841dfdd..2de66391dc3f 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -618,7 +618,7 @@ in
 
   luadbi = prev.luadbi.overrideAttrs allowLua55;
 
-  luadbi-mysql = prev.luadbi-mysql.overrideAttrs (old: {
+  luadbi-mysql = (prev.luadbi-mysql.overrideAttrs allowLua55).overrideAttrs (old: {
 
     luarocksConfig = lib.recursiveUpdate old.luarocksConfig {
       variables = {
