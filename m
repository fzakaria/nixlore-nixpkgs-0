From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/pangolin: update with new traefik module
Date: Mon, 16 Feb 2026 10:01:37 +0000
Message-ID: <490985.patch.776ae1539a31@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/776ae1539a315bcc4ef9143c6bad11cc278a502c
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 525754047968..69ca8bf72611 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -238,21 +238,18 @@ in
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
         };
       };
       services = {
@@ -262,9 +259,11 @@ in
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
@@ -452,7 +451,6 @@ in
 
     services.traefik = {
       enable = true;
-      supplementaryGroups = [ "fossorial" ];
       install.settings = {
         providers.http = {
           endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
@@ -479,7 +477,7 @@ in
           # common
           {
             email = cfg.letsEncryptEmail;
-            storage = "${cfg.dataDir}/config/letsencrypt/acme.json";
+            storage = "acme.json";
             caServer = "https://acme-v02.api.letsencrypt.org/directory";
           };
         entryPoints = {
