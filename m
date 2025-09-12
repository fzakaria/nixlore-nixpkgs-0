From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/windmill: Introduce systemd target unit
Date: Fri, 12 Sep 2025 13:09:22 +0000
Message-ID: <442367.patch.c9377a2ec726@nixpkgs.nixlore.dev>
In-Reply-To: <442367@nixpkgs.nixlore.dev>
References: <442367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442367/commits/c9377a2ec726db0d5487375ec05450bddb1b1f30
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windmill consists of multiple services, all can be started/stopped/controlled/ordered
by the newly introduced windmill.target unit.
---
 nixos/modules/services/web-apps/windmill.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/windmill.nix b/nixos/modules/services/web-apps/windmill.nix
index 66b38a99a060..e4aa0bf0ec77 100644
--- a/nixos/modules/services/web-apps/windmill.nix
+++ b/nixos/modules/services/web-apps/windmill.nix
@@ -113,6 +113,18 @@ in
       ];
     };
 
+    systemd.targets.windmill = {
+      description = "Windmill";
+      wantedBy = [ "multi-user.target" ];
+      requires =
+        [ ]
+        ++ (lib.optionals config.systemd.services.windmill-server.enable [ "windmill-server.service" ])
+        ++ (lib.optionals config.systemd.services.windmill-worker.enable [ "windmill-worker.service" ])
+        ++ (lib.optionals config.systemd.services.windmill-worker-native.enable [
+          "windmill-worker-native.service"
+        ]);
+    };
+
     systemd.services =
       let
         useUrlPath = (cfg.database.urlPath != null);
@@ -202,7 +214,7 @@ in
         windmill-server = {
           description = "Windmill server";
           after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
+          partOf = [ "windmill.target" ];
 
           serviceConfig = serviceConfig // {
             StateDirectory = "windmill";
@@ -220,7 +232,7 @@ in
         windmill-worker = {
           description = "Windmill worker";
           after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
+          partOf = [ "windmill.target" ];
 
           serviceConfig = serviceConfig // {
             StateDirectory = "windmill-worker";
@@ -239,7 +251,7 @@ in
         windmill-worker-native = {
           description = "Windmill worker native";
           after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
+          partOf = [ "windmill.target" ];
 
           serviceConfig = serviceConfig // {
             StateDirectory = "windmill-worker-native";
