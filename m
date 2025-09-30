From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/netbird/server: make 'stateDir' configurable
Date: Tue, 30 Sep 2025 12:25:42 +0000
Message-ID: <447461.patch.5e2ec2403a0d@nixpkgs.nixlore.dev>
In-Reply-To: <447461@nixpkgs.nixlore.dev>
References: <447461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447461/commits/5e2ec2403a0d60c6076c88546de62b900988bfad
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose 'stateDir' in module options instead of an unreachable 'let' block;
with the same default as the previously unconfigurable value.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../networking/netbird/management.nix         | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
index 8d65e2e20aa6..0ff41fb2783d 100644
--- a/nixos/modules/services/networking/netbird/management.nix
+++ b/nixos/modules/services/networking/netbird/management.nix
@@ -30,8 +30,6 @@ let
 
   inherit (utils) escapeSystemdExecArgs genJqSecretsReplacementSnippet;
 
-  stateDir = "/var/lib/netbird-mgmt";
-
   settingsFormat = pkgs.formats.json { };
 
   defaultSettings = {
@@ -72,7 +70,7 @@ let
       TrustedPeers = [ "0.0.0.0/0" ];
     };
 
-    Datadir = "${stateDir}/data";
+    Datadir = "${cfg.stateDir}/data";
     DataStoreEncryptionKey = "very-insecure-key";
     StoreConfig = {
       Engine = "sqlite";
@@ -141,6 +139,12 @@ in
 
     package = mkPackageOption pkgs "netbird-management" { };
 
+    stateDir = mkOption {
+      type = str;
+      description = "Toplevel directory containing management server persistent state";
+      default = "/var/lib/netbird-mgmt";
+    };
+
     domain = mkOption {
       type = str;
       description = "The domain under which the management API runs.";
@@ -258,7 +262,7 @@ in
             TrustedPeers = [ "0.0.0.0/0" ];
           };
 
-          Datadir = "''${stateDir}/data";
+          Datadir = "''${cfg.stateDir}/data";
           DataStoreEncryptionKey = "genEVP6j/Yp2EeVujm0zgqXrRos29dQkpvX0hHdEUlQ=";
           StoreConfig = { Engine = "sqlite"; };
 
@@ -381,7 +385,7 @@ in
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ managementFile ];
 
-      preStart = genJqSecretsReplacementSnippet managementConfig "${stateDir}/management.json";
+      preStart = genJqSecretsReplacementSnippet managementConfig "${cfg.stateDir}/management.json";
 
       serviceConfig = {
         ExecStart = escapeSystemdExecArgs (
@@ -390,10 +394,10 @@ in
             "management"
             # Config file
             "--config"
-            "${stateDir}/management.json"
+            "${cfg.stateDir}/management.json"
             # Data directory
             "--datadir"
-            "${stateDir}/data"
+            "${cfg.stateDir}/data"
             # DNS domain
             "--dns-domain"
             cfg.dnsDomain
@@ -427,7 +431,7 @@ in
         ];
         StateDirectoryMode = "0750";
         RuntimeDirectoryMode = "0750";
-        WorkingDirectory = stateDir;
+        WorkingDirectory = cfg.stateDir;
 
         # hardening
         LockPersonality = true;
