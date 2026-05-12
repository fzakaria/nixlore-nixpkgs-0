From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/pam: add rosec
Date: Tue, 12 May 2026 17:05:58 +0000
Message-ID: <519494.patch.a4d7562390d0@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/a4d7562390d0b018e464ac8c8cb1b4169667c62e
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds security.pam.services.<name>.rosec.enable to automatically
unlock the user's rosec vault on login.
---
 nixos/modules/security/pam.nix            | 31 +++++++++++++++++++++++
 nixos/modules/services/security/rosec.nix | 22 ++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 6caedcd2ddc9..c263c04cb0c3 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -686,6 +686,18 @@ let
           '';
         };
 
+        rosec = {
+          enable = lib.mkOption {
+            default = false;
+            type = lib.types.bool;
+            description = ''
+              If enabled, pam_rosec will attempt to automatically unlock the
+              user's rosec vault upon login. If the user login password does not
+              match their vault password, rosec will prompt separately after login.
+            '';
+          };
+        };
+
         enableUMask = lib.mkOption {
           default = config.security.pam.enableUMask;
           defaultText = lib.literalExpression "config.security.pam.enableUMask";
@@ -1209,6 +1221,7 @@ let
                       || cfg.kwallet.enable
                       || cfg.enableGnomeKeyring
                       || cfg.oo7.enable
+                      || cfg.rosec.enable
                       || config.services.intune.enable
                       || cfg.googleAuthenticator.enable
                       || cfg.gnupg.enable
@@ -1278,6 +1291,12 @@ let
                       control = "optional";
                       modulePath = "${pkgs.oo7-pam}/lib/security/pam_oo7.so";
                     }
+                    {
+                      name = "rosec";
+                      enable = cfg.rosec.enable;
+                      control = "optional";
+                      modulePath = "${pkgs.rosec}/lib/security/pam_rosec.so";
+                    }
                     {
                       name = "intune";
                       enable = config.services.intune.enable;
@@ -1499,6 +1518,12 @@ let
                 control = "optional";
                 modulePath = "${pkgs.oo7-pam}/lib/security/pam_oo7.so";
               }
+              {
+                name = "rosec";
+                enable = cfg.rosec.enable;
+                control = "optional";
+                modulePath = "${pkgs.rosec}/lib/security/pam_rosec.so";
+              }
             ];
 
             session = utils.pam.autoOrderRules [
@@ -1726,6 +1751,12 @@ let
                   auto_start = true;
                 };
               }
+              {
+                name = "rosec";
+                enable = cfg.rosec.enable;
+                control = "optional";
+                modulePath = "${pkgs.rosec}/lib/security/pam_rosec.so";
+              }
               {
                 name = "gnupg";
                 enable = cfg.gnupg.enable;
diff --git a/nixos/modules/services/security/rosec.nix b/nixos/modules/services/security/rosec.nix
index 9386e7c21bef..e0d7f079d5cf 100644
--- a/nixos/modules/services/security/rosec.nix
+++ b/nixos/modules/services/security/rosec.nix
@@ -12,6 +12,22 @@ in
     enable = lib.mkEnableOption "rosec, a secrets daemon implementing the freedesktop.org Secret Service API";
 
     package = lib.mkPackageOption pkgs "rosec" { };
+
+    pam = {
+      enable = lib.mkEnableOption "PAM integration to automatically unlock the rosec vault on login";
+
+      services = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ "login" ];
+        example = [
+          "login"
+          "greetd"
+        ];
+        description = ''
+          List of PAM services for which to enable rosec automatic unlock.
+        '';
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -22,6 +38,12 @@ in
     systemd.packages = [ cfg.package ];
 
     xdg.portal.extraPortals = [ cfg.package ];
+
+    security.pam.services = lib.mkIf cfg.pam.enable (
+      lib.genAttrs cfg.pam.services (_: {
+        rosec.enable = true;
+      })
+    );
   };
 
   meta.maintainers = with lib.maintainers; [ mikilio ];
