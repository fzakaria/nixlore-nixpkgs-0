From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/filesender: add state dirs; fix db service priority
Date: Thu, 05 Nov 2026 15:30:39 +0000
Message-ID: <583660.patch.9f14778d19f2@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/9f14778d19f20c3f7b91feb524117a21947f8593
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/filesender.nix  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
index 071070b60a9c..3d83c8cf4479 100644
--- a/nixos/modules/services/web-apps/filesender.nix
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -17,8 +17,8 @@ let
 in
 {
   meta = {
-    maintainers = with lib.maintainers; [ nhnn ];
     doc = ./filesender.md;
+    teams = with lib.teams; [ ngi ];
   };
 
   options.services.filesender = with lib; {
@@ -146,6 +146,7 @@ in
         group = config.services.nginx.group;
         phpEnv = {
           FILESENDER_CONFIG_DIR = toString filesenderConfigDirectory;
+          FILESENDER_LOG_DIR = "/var/log/filesender";
         };
         settings = {
           "listen.owner" = config.services.nginx.user;
@@ -208,6 +209,10 @@ in
         db_type = "pgsql";
         db_username = cfg.database.user;
         db_database = cfg.database.name;
+
+        tmp_path = lib.mkDefault "/var/lib/filesender/tmp";
+        storage_filesystem_path = lib.mkDefault "/var/lib/filesender/files";
+        storage_filesystem_shred_path = lib.mkDefault "/var/lib/filesender/shredfiles";
       }
     ];
 
@@ -216,15 +221,19 @@ in
 
       wantedBy = [
         "multi-user.target"
+      ];
+      before = [
         "phpfpm-filesender.service"
       ];
-      after = [ "postgresql.target" ];
+      after = lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
 
       restartIfChanged = true;
 
       serviceConfig = {
         Environment = [
           "FILESENDER_CONFIG_DIR=${toString filesenderConfigDirectory}"
+          "FILESENDER_LOG_DIR=/var/log/filesender"
         ];
         Type = "oneshot";
         Group = config.services.nginx.group;
@@ -239,5 +248,12 @@ in
       createHome = true;
       isSystemUser = true;
     };
+
+    systemd.tmpfiles.rules = [
+      "d /var/lib/filesender 0750 ${cfg.user} ${config.services.nginx.group} -"
+      "d /var/lib/filesender/files 0750 ${cfg.user} ${config.services.nginx.group} -"
+      "d /var/lib/filesender/tmp 0750 ${cfg.user} ${config.services.nginx.group} -"
+      "d /var/log/filesender 0750 ${cfg.user} ${config.services.nginx.group} -"
+    ];
   };
 }
