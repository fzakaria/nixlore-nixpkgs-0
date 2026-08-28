From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/prosody: add extraModules to MUC components
Date: Fri, 28 Aug 2026 21:18:11 +0000
Message-ID: <557515.patch.28d3f5cfcdd9@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/28d3f5cfcdd9ab49177cb4dfdfe60102a82d0a6d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 7081bd73c16e..4a69906d2779 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -422,6 +422,11 @@ let
         default = "en";
         description = "Default room language.";
       };
+      extraModules = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "Additional modules to load on this MUC component.";
+      };
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -584,7 +589,15 @@ let
 
       ${lib.concatMapStrings (muc: ''
         Component ${toLua muc.domain} "muc"
-            modules_enabled = {${optionalString cfg.modules.mam ''"muc_mam",''}${optionalString muc.allowners_muc ''"muc_allowners",''}${optionalString muc.moderation ''"muc_moderation",''}${optionalString (lib.elem "muc_notifications" cfg.package.communityModules) ''"muc_notifications",''} }
+            modules_enabled = ${
+              toLua (
+                optional cfg.modules.mam "muc_mam"
+                ++ optional muc.allowners_muc "muc_allowners"
+                ++ optional muc.moderation "muc_moderation"
+                ++ optional (lib.elem "muc_notifications" cfg.package.communityModules) "muc_notifications"
+                ++ muc.extraModules
+              )
+            }
             name = ${toLua muc.name}
             restrict_room_creation = ${toLua muc.restrictRoomCreation}
             max_history_messages = ${toLua muc.maxHistoryMessages}
