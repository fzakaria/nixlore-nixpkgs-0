From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pam: drop yubico module support
Date: Tue, 09 Dec 2025 09:36:21 +0000
Message-ID: <469246.patch.6afd08964d7e@nixpkgs.nixlore.dev>
In-Reply-To: <469246@nixpkgs.nixlore.dev>
References: <469246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469246/commits/6afd08964d7ee8e687d28df0ab3eb2fda8b9c934
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 114 +++------------------------------
 1 file changed, 10 insertions(+), 104 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 21859a64d74b..da18eb4c3594 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -135,6 +135,11 @@ let
 
       imports = [
         (lib.mkRenamedOptionModule [ "enableKwallet" ] [ "kwallet" "enable" ])
+        (lib.mkRemovedOptionModule [ "yubicoAuth" ] ''
+          security.pam.services.<name>.yubicoAuth has been removed as
+          yubico-pam module has been deprecated by Yubico. Consider
+          switching to security.pam.services.<name>.u2fAuth instead.
+        '')
       ];
 
       options = {
@@ -228,17 +233,6 @@ let
           '';
         };
 
-        yubicoAuth = lib.mkOption {
-          default = config.security.pam.yubico.enable;
-          defaultText = lib.literalExpression "config.security.pam.yubico.enable";
-          type = lib.types.bool;
-          description = ''
-            If set, users listed in
-            {file}`~/.yubico/authorized_yubikeys`
-            are able to log in with the associated Yubikey tokens.
-          '';
-        };
-
         googleAuthenticator = {
           enable = lib.mkOption {
             default = false;
@@ -908,22 +902,6 @@ let
                     };
                   }
                 )
-                (
-                  let
-                    yubi = config.security.pam.yubico;
-                  in
-                  {
-                    name = "yubico";
-                    enable = cfg.yubicoAuth;
-                    control = yubi.control;
-                    modulePath = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
-                    settings = {
-                      inherit (yubi) mode debug;
-                      chalresp_path = yubi.challengeResponsePath;
-                      id = lib.mkIf (yubi.mode == "client") yubi.id;
-                    };
-                  }
-                )
                 (
                   let
                     dp9ik = config.security.pam.dp9ik;
@@ -1631,6 +1609,11 @@ in
       [ "security" "pam" "u2f" "cue" ]
       [ "security" "pam" "u2f" "settings" "cue" ]
     )
+    (lib.mkRemovedOptionModule [ "security" "pam" "yubico" ] ''
+      security.pam.yubico options have been removed as
+      yubico-pam module has been deprecated by Yubico.
+      Consider switching to security.pam.u2f instead.
+    '')
   ];
 
   ###### interface
@@ -2095,83 +2078,6 @@ in
       };
     };
 
-    security.pam.yubico = {
-      enable = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = ''
-          Enables Yubico PAM (`yubico-pam`) module.
-
-          If set, users listed in
-          {file}`~/.yubico/authorized_yubikeys`
-          are able to log in with the associated Yubikey tokens.
-
-          The file must have only one line:
-          `username:yubikey_token_id1:yubikey_token_id2`
-          More information can be found [here](https://developers.yubico.com/yubico-pam/).
-        '';
-      };
-      control = lib.mkOption {
-        default = "sufficient";
-        type = lib.types.enum [
-          "required"
-          "requisite"
-          "sufficient"
-          "optional"
-        ];
-        description = ''
-          This option sets pam "control".
-          If you want to have multi factor authentication, use "required".
-          If you want to use Yubikey instead of regular password, use "sufficient".
-
-          Read
-          {manpage}`pam.conf(5)`
-          for better understanding of this option.
-        '';
-      };
-      id = lib.mkOption {
-        example = "42";
-        type = lib.types.str;
-        description = "client id";
-      };
-
-      debug = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = ''
-          Debug output to stderr.
-        '';
-      };
-      mode = lib.mkOption {
-        default = "client";
-        type = lib.types.enum [
-          "client"
-          "challenge-response"
-        ];
-        description = ''
-          Mode of operation.
-
-          Use "client" for online validation with a YubiKey validation service such as
-          the YubiCloud.
-
-          Use "challenge-response" for offline validation using YubiKeys with HMAC-SHA-1
-          Challenge-Response configurations. See the man-page {manpage}`ykpamcfg(1)` for further
-          details on how to configure offline Challenge-Response validation.
-
-          More information can be found [here](https://developers.yubico.com/yubico-pam/Authentication_Using_Challenge-Response.html).
-        '';
-      };
-      challengeResponsePath = lib.mkOption {
-        default = null;
-        type = lib.types.nullOr lib.types.path;
-        description = ''
-          If not null, set the path used by yubico pam module where the challenge expected response is stored.
-
-          More information can be found [here](https://developers.yubico.com/yubico-pam/Authentication_Using_Challenge-Response.html).
-        '';
-      };
-    };
-
     security.pam.zfs = {
       enable = lib.mkOption {
         default = false;
