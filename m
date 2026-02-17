From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/pangolin: update with new traefik module
Date: Tue, 17 Feb 2026 21:30:41 +0000
Message-ID: <491513.patch.aa172852c2d3@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/aa172852c2d3d105d5aee7b4cd9b70cf58b81c0a
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 2bd284a97472..13252670cc72 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -214,21 +214,23 @@ in
     # make tunnels declarative by calling API
     ###
     systemd = {
-      tmpfiles.settings."10-fossorial-paths" = {
-        "${cfg.dataDir}".d = {
-          user = "pangolin";
-          group = "fossorial";
-          mode = "0770";
-        };
-        "${cfg.dataDir}/config".d = {
-          user = "pangolin";
-          group = "fossorial";
-          mode = "0770";
-        };
-        "${cfg.dataDir}/config/letsencrypt".d = {
-          user = "traefik";
-          group = "fossorial";
-          mode = "0700";
+      tmpfiles.settings = {
+        "10-fossorial-paths" = {
+          "${cfg.dataDir}".d = {
+            user = "pangolin";
+            group = "fossorial";
+            mode = "0770";
+          };
+          "${cfg.dataDir}/config".d = {
+            user = "pangolin";
+            group = "fossorial";
+            mode = "0770";
+          };
+          "${cfg.dataDir}/config/letsencrypt".d = {
+            user = "traefik";
+            group = "fossorial";
+            mode = "0770";
+          };
         };
       };
       services = {
@@ -238,9 +240,11 @@ in
           requires = [ "network.target" ];
           after = [ "network.target" ];
 
+          # need to do the symlinks here because of strict
+          # systemd tmpfiles unsafe path transitions
           preStart = ''
-            mkdir -p ${cfg.dataDir}/config
-            cp -f ${cfgFile} ${cfg.dataDir}/config/config.yml
+            ln -sf  ${cfgFile} ${cfg.dataDir}/config/config.yml
+            ln -sft ${cfg.dataDir}/config/ ${config.services.traefik.dataDir}
           '';
 
           serviceConfig = {
@@ -426,6 +430,8 @@ in
       };
     };
 
+    # needed so that traefik can write to the acme.json
+    systemd.services.traefik.serviceConfig.ReadWritePaths = [ "${cfg.dataDir}/config/letsencrypt/" ];
     services.traefik = {
       enable = true;
       supplementaryGroups = [ "fossorial" ];
