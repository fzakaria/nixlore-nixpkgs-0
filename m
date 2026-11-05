From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/filesender: use systemd.tmpfiles.settings
Date: Thu, 05 Nov 2026 15:30:44 +0000
Message-ID: <583660.patch.087cab06779a@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/087cab06779adb58b556a157b85950c6a6f1803e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/filesender.nix  | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
index 5add8f9105b8..13e07994d390 100644
--- a/nixos/modules/services/web-apps/filesender.nix
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -15,6 +15,9 @@ let
   cfg = config.services.filesender;
   fpm = config.services.phpfpm.pools.filesender;
 
+  logDir = "/var/log/filesender";
+  stateDir = "/var/lib/filesender";
+
   format = pkgs.formats.php { finalVariable = "config"; };
   formatPrivate = pkgs.formats.php { };
 
@@ -332,7 +335,7 @@ in
         group = config.services.nginx.group;
         phpEnv = {
           FILESENDER_CONFIG_DIR = toString filesenderConfigDirectory;
-          FILESENDER_LOG_DIR = "/var/log/filesender";
+          FILESENDER_LOG_DIR = logDir;
         };
         settings = {
           "listen.owner" = config.services.nginx.user;
@@ -441,7 +444,7 @@ in
       serviceConfig = {
         Environment = [
           "FILESENDER_CONFIG_DIR=${toString filesenderConfigDirectory}"
-          "FILESENDER_LOG_DIR=/var/log/filesender"
+          "FILESENDER_LOG_DIR=${logDir}"
         ];
         Type = "oneshot";
         Group = config.services.nginx.group;
@@ -451,17 +454,27 @@ in
     };
 
     users.extraUsers.filesender = lib.mkIf (cfg.user == "filesender") {
-      home = "/var/lib/filesender";
+      home = stateDir;
       group = config.services.nginx.group;
       createHome = true;
       isSystemUser = true;
     };
 
-    systemd.tmpfiles.rules = [
-      "d /var/lib/filesender 0750 ${cfg.user} ${config.services.nginx.group} -"
-      "d /var/lib/filesender/files 0750 ${cfg.user} ${config.services.nginx.group} -"
-      "d /var/lib/filesender/tmp 0750 ${cfg.user} ${config.services.nginx.group} -"
-      "d /var/log/filesender 0750 ${cfg.user} ${config.services.nginx.group} -"
-    ];
+    systemd.tmpfiles.settings = {
+      "10-filesender" =
+        let
+          settings = {
+            mode = "0750";
+            user = cfg.user;
+            group = config.services.nginx.group;
+          };
+        in
+        {
+          "${logDir}".d = settings;
+          "${stateDir}".d = settings;
+          "${stateDir}/files".d = settings;
+          "${stateDir}/tmp".d = settings;
+        };
+    };
   };
 }
