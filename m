From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/tests/traefik: update test to new module
Date: Mon, 16 Feb 2026 10:01:45 +0000
Message-ID: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/716e8be9571e768fb14a5cc5e62f86b42ec97aae
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  4 ++--
 .../modules/services/web-servers/traefik.nix  | 22 ++++---------------
 nixos/tests/traefik.nix                       | 22 +++++++++----------
 3 files changed, 16 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e271b3f455e5..f5f0fbe132ce 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -265,10 +265,10 @@
   "module-services-traefik-usage": [
     "index.html#module-services-traefik-usage"
   ],
-  "module-services-traefik-usage-dynamic": [
+  "module-services-traefik-usage-routing": [
     "index.html#module-services-traefik-usage-routing"
   ],
-  "module-services-traefik-usage-static": [
+  "module-services-traefik-usage-install": [
     "index.html#module-services-traefik-usage-install"
   ],
   "module-services-traefik-migrating-to-26.11": [
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 11ced78856fc..73eda1f5d358 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -382,7 +382,7 @@ in
         '';
       }
       {
-        assertion = !(isDefault "routing.files") -> !(isDefault "routing.dir");
+        assertion = !(isDefault "routing.files") -> cfg.routing.dir != null;
         message = ''
           'services.traefik.routing.files' requires the routing file provider to be set
           to a directory. Please set a path for 'services.traefik.routing.dir'.
@@ -434,7 +434,7 @@ in
 
     # If a routing file or directory has been set, add it as a provider in the install configuration
     services.traefik = mkIf (isDefault "install.file") {
-      routing.files = mkIf (!(isDefault "install.file")) {
+      routing.files = mkIf (!(isDefault "routing.settings")) {
         "custom-migrated".settings = cfg.routing.settings;
       };
       install.settings = mkMerge [
@@ -465,18 +465,6 @@ in
       unitConfig.Documentation = "https://doc.traefik.io/traefik/";
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
-        # ExecStartPre = mkIf (cfg.localPlugins != [ ]) (
-        #   pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
-        #     ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
-        #       toString (
-        #         pkgs.symlinkJoin {
-        #           name = "traefik-plugins";
-        #           paths = cfg.localPlugins;
-        #         }
-        #       )
-        #     } plugins-local
-        #   ''
-        # );
         ExecStart = "${getExe cfg.package} --configfile=${installFile}";
         Type = "notify";
         User = cfg.user;
@@ -528,9 +516,7 @@ in
           }
         ) cfg.routing.files)
       ))
-      mkIf
-      (cfg.localPlugins != [ ])
-      {
+      (mkIf (cfg.localPlugins != [ ]) {
         "${cfg.dataDir}/plugins-local"."L+" = {
           inherit (cfg) user group;
           mode = "0700";
@@ -541,7 +527,7 @@ in
             }
           );
         };
-      }
+      })
     ];
 
     users = {
diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
index e647528dae50..379cf617bdfe 100644
--- a/nixos/tests/traefik.nix
+++ b/nixos/tests/traefik.nix
@@ -1,10 +1,13 @@
 # Test Traefik as a reverse proxy of a local web service
 # and a Docker container.
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 {
   name = "traefik";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ joko ];
+  meta = with lib.maintainers; {
+    maintainers = [
+      joko
+      jackr
+    ];
   };
 
   nodes = {
@@ -37,7 +40,7 @@
         services.traefik = {
           enable = true;
 
-          dynamicConfigOptions = {
+          routing.files.NixOSTest.settings = {
             http.routers.simplehttp = {
               rule = "Host(`simplehttp.traefik.test`)";
               entryPoints = [ "web" ];
@@ -53,21 +56,16 @@
             };
           };
 
-          staticConfigOptions = {
+          install.settings = {
             global = {
               checkNewVersion = false;
               sendAnonymousUsage = false;
             };
 
-            entryPoints.web.address = ":\${HTTP_PORT}";
+            entryPoints.web.address = ":80";
 
             providers.docker.exposedByDefault = false;
           };
-          environmentFiles = [
-            (pkgs.writeText "traefik.env" ''
-              HTTP_PORT=80
-            '')
-          ];
         };
 
         systemd.services.simplehttp = {
@@ -99,7 +97,7 @@
             "curl -sSf -H Host:nginx.traefik.test http://traefik/"
         )
 
-    with subtest("Check that dynamic configuration works"):
+    with subtest("Check that routing configuration works"):
         assert "Directory listing for " in client.succeed(
             "curl -sSf -H Host:simplehttp.traefik.test http://traefik/"
         )
