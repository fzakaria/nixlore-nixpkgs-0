From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/warpgate: revert dropping `settings.recordings` and deprecate it
Date: Wed, 28 Oct 2026 02:20:37 +0000
Message-ID: <579895.patch.5d820bf36010@nixpkgs.nixlore.dev>
In-Reply-To: <579895@nixpkgs.nixlore.dev>
References: <579895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579895/commits/5d820bf36010f9e3b73d5755e4df00498d2400f3
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/warpgate.nix | 30 +++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index bf0d561fa446..ce85d2a07608 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -138,6 +138,28 @@ in
                 ]
               '';
             };
+            recordings = mkOption {
+              description = ''
+                Settings for session recordings.
+                Deprecated in settings file, moved to in-app settings.
+              '';
+              default = null;
+              type = nullOr (submodule {
+                freeformType = yaml.type;
+                options = {
+                  enable = mkOption {
+                    description = "Whether to enable session recording.";
+                    default = true;
+                    type = bool;
+                  };
+                  path = mkOption {
+                    description = "Path to store session recordings.";
+                    default = "/var/lib/warpgate/recordings";
+                    type = str;
+                  };
+                };
+              });
+            };
             external_host = mkOption {
               description = ''
                 Configure the domain name of this Warpgate instance.
@@ -597,16 +619,16 @@ in
           assertion = !(lib.hasAttr "config_provider" cfg.settings);
           message = "`services.warpgate.settings.config_provider` is a legacy option that has been removed since 0.14.0. Please do not set this option.";
         }
-        {
-          assertion = !(lib.hasAttr "recordings" cfg.settings);
-          message = "`services.warpgate.settings.recordings` has been deprecated by S3 recording storage support in 0.27.0. Please remove this section from your config and set it from admin UI.";
-        }
       ];
 
       warnings =
         optional (cfg.settings.ssh.keys != null) ''
           Warpgate's SSH keys has been deprecated in favor of being stored in database in 0.29.0.
           Please remove `services.warpgate.ssh.keys` after upgrading and first start of service so that it migrates existing keys into database.
+        ''
+        ++ optional (cfg.settings.recordings != null) ''
+          `services.warpgate.settings.recordings` has been deprecated by S3 recording storage support in 0.27.0.
+          Please remove this section from your config and set it from admin UI.
         '';
 
       environment.systemPackages = [ cfg.package ];
