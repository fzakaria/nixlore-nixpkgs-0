From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add rule for `pam_umask`
Date: Sun, 11 Jan 2026 19:46:52 +0000
Message-ID: <479119.patch.b641daeb6ab5@nixpkgs.nixlore.dev>
In-Reply-To: <479119@nixpkgs.nixlore.dev>
References: <479119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479119/commits/b641daeb6ab55aa53071ac8062ddbdac542f25f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f7a1598dfc87aa7eaa8ef64353884c670b85a1b)
---
 nixos/modules/security/pam.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 21859a64d74b..3bcac1371081 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -583,6 +583,13 @@ let
           '';
         };
 
+        enableUMask = lib.mkOption {
+          default = config.security.pam.enableUMask;
+          defaultText = lib.literalExpression "config.security.pam.enableUMask";
+          type = lib.types.bool;
+          description = "If enabled, the pam_umask module will be loaded.";
+        };
+
         failDelay = {
           enable = lib.mkOption {
             type = lib.types.bool;
@@ -1292,6 +1299,12 @@ let
                   disable = cfg.ttyAudit.disablePattern;
                 };
               }
+              {
+                name = "umask";
+                enable = cfg.enableUMask;
+                control = "optional";
+                modulePath = "${package}/lib/security/pam_umask.so";
+              }
               {
                 name = "systemd_home";
                 enable = config.services.homed.enable;
@@ -2208,6 +2221,8 @@ in
       };
     };
 
+    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";
+
     security.pam.enableEcryptfs = lib.mkEnableOption "eCryptfs PAM module (mounting ecryptfs home directory on login)";
     security.pam.enableFscrypt = lib.mkEnableOption ''
       fscrypt, to automatically unlock directories with the user's login password.
