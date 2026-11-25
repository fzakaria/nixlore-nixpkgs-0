From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/part-db: configure socket access via fpm settings
Date: Wed, 25 Nov 2026 00:12:27 +0000
Message-ID: <592746.patch.4ec89ad86489@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746/commits/4ec89ad8648996813664223d94fcd286e0b94868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67c057f3fa1c15e33eb882551222eb314a8e8289)
---
 nixos/modules/services/web-apps/part-db.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
index 07ff8e7e88ca..267283c86f7e 100644
--- a/nixos/modules/services/web-apps/part-db.nix
+++ b/nixos/modules/services/web-apps/part-db.nix
@@ -157,8 +157,7 @@ in
         };
         settings = {
           "listen.mode" = lib.mkDefault "0660";
-          "listen.owner" = lib.mkDefault "part-db";
-          "listen.group" = lib.mkDefault "part-db";
+          "listen.owner" = lib.mkDefault config.services.nginx.user;
           "pm" = lib.mkDefault "dynamic";
           "pm.max_children" = lib.mkDefault 32;
           "pm.start_servers" = lib.mkDefault 2;
@@ -273,10 +272,6 @@ in
             "part-db-migrate.service"
             "postgresql.target"
           ];
-          # ensure nginx can access the php-fpm socket
-          postStart = ''
-            ${lib.getExe' pkgs.acl "setfacl"} -m 'u:${config.services.nginx.user}:rw' ${config.services.phpfpm.pools.part-db.socket}
-          '';
         };
       };
 
