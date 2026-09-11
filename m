From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tpm2: use formats.json over builtins.toJSON
Date: Fri, 11 Sep 2026 16:57:24 +0000
Message-ID: <562338.patch.0aad9b031eac@nixpkgs.nixlore.dev>
In-Reply-To: <562338@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338/commits/0aad9b031eac69f988620769a5b7ddc7675e052c
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives us proper human readable formatting.
---
 nixos/modules/security/tpm2.nix | 37 +++++++++++++++------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 9c9c857fa820..88047e64050c 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -6,6 +6,7 @@
 }:
 let
   cfg = config.security.tpm2;
+  json = pkgs.formats.json { };
 
   # This snippet is taken from tpm2-tss/dist/tpm-udev.rules, but modified to allow custom user/groups
   # The idea is that the tssUser is allowed to access the TPM and kernel TPM resource manager, while
@@ -24,26 +25,22 @@ let
     }
   '';
 
-  fapiConfig = (
-    pkgs.writeText "fapi-config.json" (
-      builtins.toJSON (
-        {
-          profile_name = cfg.fapi.profileName;
-          profile_dir = cfg.fapi.profileDir;
-          user_dir = cfg.fapi.userDir;
-          system_dir = cfg.fapi.systemDir;
-          tcti = cfg.fapi.tcti;
-          system_pcrs = cfg.fapi.systemPcrs;
-          log_dir = cfg.fapi.logDir;
-          firmware_log_file = cfg.fapi.firmwareLogFile;
-          ima_log_file = cfg.fapi.imaLogFile;
-        }
-        // lib.optionalAttrs (cfg.fapi.ekCertLess != null) {
-          ek_cert_less = lib.boolToYesNo cfg.fapi.ekCertLess;
-        }
-        // lib.optionalAttrs (cfg.fapi.ekFingerprint != null) { ek_fingerprint = cfg.fapi.ekFingerprint; }
-      )
-    )
+  fapiConfig = json.generate "fapi-config.json" (
+    {
+      profile_name = cfg.fapi.profileName;
+      profile_dir = cfg.fapi.profileDir;
+      user_dir = cfg.fapi.userDir;
+      system_dir = cfg.fapi.systemDir;
+      tcti = cfg.fapi.tcti;
+      system_pcrs = cfg.fapi.systemPcrs;
+      log_dir = cfg.fapi.logDir;
+      firmware_log_file = cfg.fapi.firmwareLogFile;
+      ima_log_file = cfg.fapi.imaLogFile;
+    }
+    // lib.optionalAttrs (cfg.fapi.ekCertLess != null) {
+      ek_cert_less = lib.boolToYesNo cfg.fapi.ekCertLess;
+    }
+    // lib.optionalAttrs (cfg.fapi.ekFingerprint != null) { ek_fingerprint = cfg.fapi.ekFingerprint; }
   );
 in
 {
