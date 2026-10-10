From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luaPackages.luadbi-postgresql: support Lua 5.5
Date: Sat, 10 Oct 2026 04:10:03 +0000
Message-ID: <572339.patch.356bda7b7d1c@nixpkgs.nixlore.dev>
In-Reply-To: <572339@nixpkgs.nixlore.dev>
References: <572339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572339/commits/356bda7b7d1c604e9b030e5b4cbe37896d91ed4e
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
index 2de66391dc3f..7f1520e89af8 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -632,7 +632,7 @@ in
     ];
   });
 
-  luadbi-postgresql = prev.luadbi-postgresql.overrideAttrs (old: {
+  luadbi-postgresql = (prev.luadbi-postgresql.overrideAttrs allowLua55).overrideAttrs (old: {
     buildInputs = old.buildInputs ++ [
       (lib.getDev libpq)
     ];
