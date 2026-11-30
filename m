From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kmscon: add kmscon-lock pam service
Date: Mon, 30 Nov 2026 05:24:19 +0000
Message-ID: <595389.patch.cd9c71a1c438@nixpkgs.nixlore.dev>
In-Reply-To: <595389@nixpkgs.nixlore.dev>
References: <595389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595389/commits/cd9c71a1c43835b2b8be0cb93b11931488280d07
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 90 +++++++++++++++-----------
 1 file changed, 51 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index fc3361e308e8..26d41280894b 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -196,49 +196,61 @@ in
 
     systemd.suppressedSystemUnits = [ "getty@.service" ];
 
-    security.pam.services.kmscon = lib.mkIf cfg.config.libseat {
-      useDefaultRules = false;
-      rules = {
-        auth = utils.pam.autoOrderRules [
+    security.pam.services = {
+      kmscon-lock = {
+        useDefaultRules = false;
+        rules.auth = utils.pam.autoOrderRules [
           {
-            name = "permit";
-            control = "required";
-            modulePath = "${config.security.pam.package}/lib/security/pam_permit.so";
-          }
-        ];
-        account = utils.pam.autoOrderRules [
-          {
-            name = "unix";
-            control = "required";
-            modulePath = config.security.pam.pam_unixModulePath;
-          }
-        ];
-        session = utils.pam.autoOrderRules [
-          {
-            name = "env";
-            control = "required";
-            modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
-            settings = {
-              conffile = "/etc/pam/environment";
-              readenv = 0;
-            };
-          }
-          {
-            name = "unix";
-            control = "required";
-            modulePath = config.security.pam.pam_unixModulePath;
-          }
-          {
-            name = "systemd";
-            control = "optional";
-            modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
-            settings = {
-              type = "tty";
-              class = "greeter";
-            };
+            name = "login";
+            control = "include";
+            modulePath = "login";
           }
         ];
       };
+      kmscon = lib.mkIf cfg.config.libseat {
+        useDefaultRules = false;
+        rules = {
+          auth = utils.pam.autoOrderRules [
+            {
+              name = "permit";
+              control = "required";
+              modulePath = "${config.security.pam.package}/lib/security/pam_permit.so";
+            }
+          ];
+          account = utils.pam.autoOrderRules [
+            {
+              name = "unix";
+              control = "required";
+              modulePath = config.security.pam.pam_unixModulePath;
+            }
+          ];
+          session = utils.pam.autoOrderRules [
+            {
+              name = "env";
+              control = "required";
+              modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
+              settings = {
+                conffile = "/etc/pam/environment";
+                readenv = 0;
+              };
+            }
+            {
+              name = "unix";
+              control = "required";
+              modulePath = config.security.pam.pam_unixModulePath;
+            }
+            {
+              name = "systemd";
+              control = "optional";
+              modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
+              settings = {
+                type = "tty";
+                class = "greeter";
+              };
+            }
+          ];
+        };
+      };
     };
   };
 
