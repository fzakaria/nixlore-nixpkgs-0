From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] nixos/ncps: Fix the location of SQLite migrations
Date: Tue, 30 Dec 2025 22:10:48 +0000
Message-ID: <475423.patch.80d0b43ba8e0@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/80d0b43ba8e028020948fa4d25ecd820c9e16406
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The location of the migration files has changed in ncps v0.6.0.
---
 nixos/modules/services/networking/ncps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 7282dcffb938..bd26b09cbfb5 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -409,7 +409,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
-        ${lib.getExe cfg.dbmatePackage} --migrations-dir=${cfg.package}/share/ncps/db/migrations --url=${cfg.cache.databaseURL} up
+        ${lib.getExe cfg.dbmatePackage} --migrations-dir=${cfg.package}/share/ncps/db/migrations/sqlite --url=${cfg.cache.databaseURL} up
       '';
 
       serviceConfig = lib.mkMerge [
