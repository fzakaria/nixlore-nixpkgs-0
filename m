From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporter-borgmatic: allow to specify package
Date: Wed, 25 Nov 2026 21:15:31 +0000
Message-ID: <593284.patch.46223b4f1370@nixpkgs.nixlore.dev>
In-Reply-To: <593284@nixpkgs.nixlore.dev>
References: <593284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593284/commits/46223b4f137060c92d867d39ebd725d1755ef866
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 045128419c34b4b4e2b698b2d54a32e9c955322d)
---
 .../prometheus/exporters/borgmatic.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix b/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
index b6b2c884a707..c765cf3952c4 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
@@ -10,12 +10,15 @@ let
 in
 {
   port = 9996;
-  extraOpts.configFile = lib.mkOption {
-    type = lib.types.path;
-    default = "/etc/borgmatic/config.yaml";
-    description = ''
-      The path to the borgmatic config file
-    '';
+  extraOpts = {
+    package = lib.mkPackageOption pkgs "prometheus-borgmatic-exporter" { };
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      default = "/etc/borgmatic/config.yaml";
+      description = ''
+        The path to the borgmatic config file
+      '';
+    };
   };
 
   serviceOpts = {
@@ -24,7 +27,7 @@ in
       ProtectSystem = false;
       ProtectHome = lib.mkForce false;
       ExecStart = ''
-        ${pkgs.prometheus-borgmatic-exporter}/bin/borgmatic-exporter run \
+        ${lib.getExe cfg.package} run \
           --host ${cfg.listenAddress} \
           --port ${toString cfg.port} \
           --config ${toString cfg.configFile} \
