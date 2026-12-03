From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/greetd: start a session without shadow's login PAM service
Date: Thu, 03 Dec 2026 15:29:39 +0000
Message-ID: <597088.patch.84e693212425@nixpkgs.nixlore.dev>
In-Reply-To: <597088@nixpkgs.nixlore.dev>
References: <597088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597088/commits/84e6932124259a9a3203d4b81b301cdc8231dc36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #526154 the greetd PAM service only delegates to the login
service, which is defined by the shadow module. With
security.shadow.enable = false there is no login service, so
pam_acct_mgmt fails with PERM_DENIED and nixosTests.greetd-no-shadow
has failed since. Only delegate when shadow is enabled, and otherwise
use the default rules with startSession.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 25676723f96ed63b2adc4d0e8208c1c9538c29bb)
---
 .../services/display-managers/greetd.nix      | 70 ++++++++++---------
 1 file changed, 37 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 2f5746911cd1..89f3ec243fc6 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -76,39 +76,43 @@ in
     services.greetd.settings.terminal.vt = 1;
     services.greetd.settings.default_session.user = lib.mkDefault "greeter";
 
-    security.pam.services.greetd = {
-      useDefaultRules = false;
-      rules = {
-        auth = utils.pam.autoOrderRules [
-          {
-            name = "login";
-            control = "substack";
-            modulePath = "login";
-          }
-        ];
-        account = utils.pam.autoOrderRules [
-          {
-            name = "login";
-            control = "include";
-            modulePath = "login";
-          }
-        ];
-        password = utils.pam.autoOrderRules [
-          {
-            name = "login";
-            control = "substack";
-            modulePath = "login";
-          }
-        ];
-        session = utils.pam.autoOrderRules [
-          {
-            name = "login";
-            control = "include";
-            modulePath = "login";
-          }
-        ];
-      };
-    };
+    security.pam.services.greetd = lib.mkMerge [
+      (lib.mkIf config.security.shadow.enable {
+        useDefaultRules = false;
+        rules = {
+          auth = utils.pam.autoOrderRules [
+            {
+              name = "login";
+              control = "substack";
+              modulePath = "login";
+            }
+          ];
+          account = utils.pam.autoOrderRules [
+            {
+              name = "login";
+              control = "include";
+              modulePath = "login";
+            }
+          ];
+          password = utils.pam.autoOrderRules [
+            {
+              name = "login";
+              control = "substack";
+              modulePath = "login";
+            }
+          ];
+          session = utils.pam.autoOrderRules [
+            {
+              name = "login";
+              control = "include";
+              modulePath = "login";
+            }
+          ];
+        };
+      })
+      # The login PAM service is defined by the shadow module.
+      (lib.mkIf (!config.security.shadow.enable) { startSession = true; })
+    ];
 
     # This prevents nixos-rebuild from killing greetd by activating getty again
     systemd.services."autovt@${tty}".enable = false;
