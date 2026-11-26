From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/zammad: use ExecStart instead of script
Date: Thu, 26 Nov 2026 15:20:50 +0000
Message-ID: <593683.patch.11f942d71421@nixpkgs.nixlore.dev>
In-Reply-To: <593683@nixpkgs.nixlore.dev>
References: <593683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593683/commits/11f942d71421dc2f99ff087fbfce4f1e08d5f8e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need a shell.

(cherry picked from commit 9168de2a89ccc2862e22a123dd0c654fa1afaa8c)
---
 nixos/modules/services/development/zammad.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 00fcb020ec24..393626fad0ba 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -339,6 +339,7 @@ in
       serviceConfig = serviceConfig // {
         # loading all the gems takes time
         TimeoutStartSec = 1200;
+        ExecStart = "${package}/script/rails server -b ${cfg.host} -p ${toString cfg.port}";
       };
       after = [
         "network.target"
@@ -396,7 +397,6 @@ in
         fi
         echo "Done"
       '';
-      script = "./script/rails server -b ${cfg.host} -p ${toString cfg.port}";
     };
 
     systemd.tmpfiles.rules = [
@@ -411,21 +411,25 @@ in
     ];
 
     systemd.services.zammad-websocket = {
-      inherit serviceConfig environment;
+      inherit environment;
       after = [ "zammad-web.service" ];
       requires = [ "zammad-web.service" ];
       description = "Zammad websocket";
       wantedBy = [ "multi-user.target" ];
-      script = "./script/websocket-server.rb -b ${cfg.host} -p ${toString cfg.websocketPort} start";
+      serviceConfig = serviceConfig // {
+        ExecStart = "${package}/script/websocket-server.rb -b ${cfg.host} -p ${toString cfg.websocketPort} start";
+      };
     };
 
     systemd.services.zammad-worker = {
-      inherit serviceConfig environment;
+      inherit environment;
       after = [ "zammad-web.service" ];
       requires = [ "zammad-web.service" ];
       description = "Zammad background worker";
       wantedBy = [ "multi-user.target" ];
-      script = "./script/background-worker.rb start";
+      serviceConfig = serviceConfig // {
+        ExecStart = "${package}/script/background-worker.rb start";
+      };
     };
   };
 
