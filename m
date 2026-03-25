From: "kittyandrew" <andrew@kittymail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/grafana-to-ntfy: apply nixfmt
Date: Wed, 25 Mar 2026 11:43:16 +0000
Message-ID: <503343.patch.e2534bd7727f@nixpkgs.nixlore.dev>
In-Reply-To: <503343@nixpkgs.nixlore.dev>
References: <503343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503343/commits/e2534bd7727f09c1183190708503dd520dae6afe
X-GitHub-Login: kittyandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/grafana-to-ntfy.nix   | 37 ++++++++++---------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana-to-ntfy.nix b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
index 09512e1a37e0..e4b0bc2d09d9 100644
--- a/nixos/modules/services/monitoring/grafana-to-ntfy.nix
+++ b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
@@ -114,30 +114,33 @@ in
         in
         ''
           ${lib.optionalString (cfg.settings.bauthPass != null) (optionalCred "BAUTH_PASS_FILE" "BAUTH_PASS")}
-          ${lib.optionalString (cfg.settings.ntfyBAuthPass != null) (optionalCred "NTFY_BAUTH_PASS_FILE" "NTFY_BAUTH_PASS")}
+          ${lib.optionalString (cfg.settings.ntfyBAuthPass != null) (
+            optionalCred "NTFY_BAUTH_PASS_FILE" "NTFY_BAUTH_PASS"
+          )}
           exec ${lib.getExe cfg.package}
         '';
 
-      environment =
-        {
-          NTFY_URL = cfg.settings.ntfyUrl;
-          ROCKET_PORT = toString cfg.settings.port;
-          ROCKET_ADDRESS = cfg.settings.address;
-        }
-        // lib.optionalAttrs (cfg.settings.bauthUser != null) {
-          BAUTH_USER = cfg.settings.bauthUser;
-        }
-        // lib.optionalAttrs (cfg.settings.ntfyBAuthUser != null) {
-          NTFY_BAUTH_USER = cfg.settings.ntfyBAuthUser;
-        }
-        // lib.optionalAttrs cfg.settings.markdown {
-          MARKDOWN = "true";
-        };
+      environment = {
+        NTFY_URL = cfg.settings.ntfyUrl;
+        ROCKET_PORT = toString cfg.settings.port;
+        ROCKET_ADDRESS = cfg.settings.address;
+      }
+      // lib.optionalAttrs (cfg.settings.bauthUser != null) {
+        BAUTH_USER = cfg.settings.bauthUser;
+      }
+      // lib.optionalAttrs (cfg.settings.ntfyBAuthUser != null) {
+        NTFY_BAUTH_USER = cfg.settings.ntfyBAuthUser;
+      }
+      // lib.optionalAttrs cfg.settings.markdown {
+        MARKDOWN = "true";
+      };
 
       serviceConfig = {
         LoadCredential =
           lib.optional (cfg.settings.bauthPass != null) "BAUTH_PASS_FILE:${cfg.settings.bauthPass}"
-          ++ lib.optional (cfg.settings.ntfyBAuthPass != null) "NTFY_BAUTH_PASS_FILE:${cfg.settings.ntfyBAuthPass}";
+          ++ lib.optional (
+            cfg.settings.ntfyBAuthPass != null
+          ) "NTFY_BAUTH_PASS_FILE:${cfg.settings.ntfyBAuthPass}";
 
         DynamicUser = true;
 
