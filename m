From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/zammad: use ExecStart instead of script
Date: Fri, 06 Nov 2026 10:59:28 +0000
Message-ID: <583972.patch.9168de2a89cc@nixpkgs.nixlore.dev>
In-Reply-To: <583972@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972/commits/9168de2a89ccc2862e22a123dd0c654fa1afaa8c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need a shell.
---
 nixos/modules/services/development/zammad.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index dafd62669e9e..cbfade9aa41f 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -330,6 +330,7 @@ in
       serviceConfig = serviceConfig // {
         # loading all the gems takes time
         TimeoutStartSec = 1200;
+        ExecStart = "${package}/script/rails server -b ${cfg.host} -p ${toString cfg.port}";
       };
       after = [
         "network.target"
@@ -387,7 +388,6 @@ in
         fi
         echo "Done"
       '';
-      script = "./script/rails server -b ${cfg.host} -p ${toString cfg.port}";
     };
 
     systemd.tmpfiles.rules = [
@@ -402,21 +402,25 @@ in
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
 
