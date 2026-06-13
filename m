From: "tsih" <tsih@tsih.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add control and openasroot options to security.pam.oath
Date: Sat, 13 Jun 2026 15:28:10 +0000
Message-ID: <531396.patch.a0d2b23e4693@nixpkgs.nixlore.dev>
In-Reply-To: <531396@nixpkgs.nixlore.dev>
References: <531396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531396/commits/a0d2b23e46939375eb72416e986267e859cbb50a
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the pam_oath module hardcoded `requisite` as the PAM control
flag, making it impossible to use OATH as an alternative to password
authentication. This adds a configurable `control` option similar to
security.pam.u2f.control.

Also adds `openasroot` to allow reading the usersfile as root before
dropping privileges, useful when the file is managed by a secrets
manager and only readable by root.

Assisted-by: Claude (claude-sonnet-4-6, Anthropic)
---
 nixos/modules/security/oath.nix | 27 +++++++++++++++++++++++++++
 nixos/modules/security/pam.nix  |  4 ++--
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/oath.nix b/nixos/modules/security/oath.nix
index 0b29c1b9ae89..c49076ecbf62 100644
--- a/nixos/modules/security/oath.nix
+++ b/nixos/modules/security/oath.nix
@@ -12,6 +12,25 @@
         '';
       };
 
+      control = lib.mkOption {
+        type = lib.types.enum [
+          "required"
+          "requisite"
+          "sufficient"
+          "optional"
+        ];
+        default = "requisite";
+        description = ''
+          This option sets pam "control".
+          If you want to have multi factor authentication, use "required".
+          If you want to use the OATH module instead of a regular password, use "sufficient".
+
+          Read
+          {manpage}`pam.conf(5)`
+          for better understanding of this option.
+        '';
+      };
+
       digits = lib.mkOption {
         type = lib.types.enum [
           6
@@ -25,6 +44,14 @@
         '';
       };
 
+      openasroot = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open the usersfile as root before dropping privileges.
+        '';
+      };
+
       window = lib.mkOption {
         type = lib.types.int;
         default = 5;
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 586ae6fd9ede..c759c8ae0db7 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1130,10 +1130,10 @@ let
                   {
                     name = "oath";
                     enable = cfg.oathAuth;
-                    control = "requisite";
+                    control = oath.control;
                     modulePath = "${pkgs.oath-toolkit}/lib/security/pam_oath.so";
                     settings = {
-                      inherit (oath) window digits;
+                      inherit (oath) window digits openasroot;
                       usersfile = oath.usersFile;
                     };
                   }
