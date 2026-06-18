From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Thu, 18 Jun 2026 16:48:26 +0000
Message-ID: <533026.patch.49521b50d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <533026@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026/commits/49521b50d7f1cfe05581bd93b50528fdecbfc114
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because fprintd does not have a mechanism to ensure user attention,
using it to authenticate to programs such as sudo or su can be an issue.
A comment was added to the PAM fprintAuth option to make this clear.

This commit adds the setting `services.fprintd.enablePam`,
which is now used to control the use of the fprintd PAM authorization.
If users do not want to enable PAM authorization for all services,
they can set this to false and explicitly allow services to use fprintd
with the `security.pam.services.<name>.fprintAuth` setting.
---
 nixos/modules/security/pam.nix              | 10 +++++++--
 nixos/modules/services/security/fprintd.nix | 24 +++++++++++++++++++++
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 586ae6fd9ede..087fb3f2d7bc 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -375,12 +375,18 @@ let
         };
 
         fprintAuth = lib.mkOption {
-          default = config.services.fprintd.enable;
-          defaultText = lib.literalExpression "config.services.fprintd.enable";
+          default = config.services.fprintd.enablePam;
+          defaultText = lib.literalExpression "config.services.fprintd.enablePam";
           type = lib.types.bool;
           description = ''
             If set, fingerprint reader will be used (if exists and
             your fingerprints are enrolled).
+
+            ::: {.note}
+            This setting should only be enabled for clients that can ensure
+            user attention, such as lockscreens.
+            See https://github.com/NixOS/nixpkgs/issues/442117
+            :::
           '';
         };
 
diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index 0ecada4edc2e..5df45f0a3f0a 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -21,6 +21,23 @@ in
 
       enable = lib.mkEnableOption "fprintd daemon and PAM module for fingerprint readers handling";
 
+      enablePam = lib.mkOption {
+        type = lib.types.bool;
+        default = cfg.enable;
+        defaultText = lib.literalExpression "config.services.fprintd.enable";
+        description = ''
+          When enabled, PAM services will be configured to use fprintd for authorization.
+
+          :::{.note}
+          Enabling this option will add fingerprint-based authorization to all
+          PAM services, including those which can authorize users in the background.
+          If this is undesired, you can override this setting on a per-service
+          basis through `config.security.pam.services.<name>.fprintAuth`.
+          See https://github.com/NixOS/nixpkgs/issues/442117
+          :::
+        '';
+      };
+
       package = lib.mkOption {
         type = lib.types.package;
         default = fprintdPkg;
@@ -49,6 +66,13 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    assertions = [
+      {
+        assertion = cfg.enablePam -> cfg.enable;
+        message = "fprintd.enablePam depends on fprintd.enable";
+      }
+    ];
+
     services.dbus.packages = [ cfg.package ];
 
     environment.systemPackages = [ cfg.package ];
