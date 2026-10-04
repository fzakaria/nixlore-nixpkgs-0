From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/radicle: fmt
Date: Sun, 04 Oct 2026 20:47:51 +0000
Message-ID: <570280.patch.a0624c17464f@nixpkgs.nixlore.dev>
In-Reply-To: <570280@nixpkgs.nixlore.dev>
References: <570280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570280/commits/a0624c17464f3b737318a42e714e2a89e0552e8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2325377fa122d4d71afe109dbed704a736a306be)
---
 nixos/modules/services/misc/radicle.nix | 57 +++++++------------------
 1 file changed, 16 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 3456faeabd0e..98bb371bc292 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -5,6 +5,7 @@
   utils,
   ...
 }:
+
 let
   cfg = config.services.radicle;
 
@@ -37,19 +38,13 @@ let
     environment = env // {
       RUST_LOG = lib.mkDefault "info";
     };
-    path = [
-      pkgs.gitMinimal
-    ];
-    documentation = [
-      "https://radicle.dev/guides/seeder"
-    ];
+    path = [ pkgs.gitMinimal ];
+    documentation = [ "https://radicle.dev/guides/seeder" ];
     after = [
       "network.target"
       "network-online.target"
     ];
-    requires = [
-      "network-online.target"
-    ];
+    requires = [ "network-online.target" ];
     wantedBy = [ "multi-user.target" ];
     serviceConfig = lib.mkMerge [
       {
@@ -132,6 +127,7 @@ let
     };
   };
 in
+
 {
   options = {
     services.radicle = {
@@ -236,9 +232,7 @@ in
             ];
           }
         '';
-        type = lib.types.submodule {
-          freeformType = json.type;
-        };
+        type = lib.types.submodule { freeformType = json.type; };
       };
       httpd = {
         enable = lib.mkEnableOption "Radicle HTTP gateway to radicle-node";
@@ -321,46 +315,30 @@ in
                 "@timer"
               ];
             };
-            confinement.packages = [
-              cfg.package
-            ];
+            confinement.packages = [ cfg.package ];
           }
           # Give only access to the private key to radicle-node.
           {
             serviceConfig =
               if cfg.privateKey == null then
-                {
-                  ImportCredential = [ credentials.privateKey ];
-                }
+                { ImportCredential = [ credentials.privateKey ]; }
               else if lib.types.path.check cfg.privateKey then
-                {
-                  LoadCredential = [ "${credentials.privateKey}:${cfg.privateKey}" ];
-                }
+                { LoadCredential = [ "${credentials.privateKey}:${cfg.privateKey}" ]; }
               else
-                {
-                  ImportCredential = [ "${cfg.privateKey}:${credentials.privateKey}" ];
-                };
+                { ImportCredential = [ "${cfg.privateKey}:${credentials.privateKey}" ]; };
           }
           {
             serviceConfig =
               if cfg.privateKeyPassphrase == null then
-                {
-                  ImportCredential = [ credentials.privateKeyPassphrase ];
-                }
+                { ImportCredential = [ credentials.privateKeyPassphrase ]; }
               else
-                {
-                  ImportCredential = [ "${cfg.privateKeyPassphrase}:${credentials.privateKeyPassphrase}" ];
-                };
+                { ImportCredential = [ "${cfg.privateKeyPassphrase}:${credentials.privateKeyPassphrase}" ]; };
           }
         ];
 
-        environment.systemPackages = [
-          rad-system
-        ];
+        environment.systemPackages = [ rad-system ];
 
-        networking.firewall = lib.mkIf cfg.node.openFirewall {
-          allowedTCPPorts = [ cfg.node.listenPort ];
-        };
+        networking.firewall = lib.mkIf cfg.node.openFirewall { allowedTCPPorts = [ cfg.node.listenPort ]; };
 
         users = {
           users.radicle = {
@@ -369,8 +347,7 @@ in
             home = env.HOME;
             isSystemUser = true;
           };
-          groups.radicle = {
-          };
+          groups.radicle = { };
         };
       }
 
@@ -405,9 +382,7 @@ in
                     "@timer"
                   ];
                 };
-                confinement.packages = [
-                  cfg.httpd.package
-                ];
+                confinement.packages = [ cfg.httpd.package ];
               }
             ];
           }
