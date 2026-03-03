From: "parnavh" <parnav100sach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel: cfg add option for start subcommand
Date: Tue, 03 Mar 2026 20:10:18 +0000
Message-ID: <496320.patch.225caebf23a6@nixpkgs.nixlore.dev>
In-Reply-To: <496320@nixpkgs.nixlore.dev>
References: <496320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496320/commits/225caebf23a69fa70eeb7f4403cea1e1869e22d7
X-GitHub-Login: parnavh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows start-from-setup and start now!
---
 nixos/modules/services/web-apps/zitadel.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index 6cfd1bbd4680..88ad0c31cd9d 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -73,6 +73,16 @@ in
         '';
       };
 
+      startCommand = mkOption {
+        type = types.enum [
+          "start-from-init"
+          "start-from-setup"
+          "start"
+        ];
+        default = "start-from-init";
+        description = "The ZITADEL subcommand to run.";
+      };
+
       settings = mkOption {
         type = lib.types.submodule {
           freeformType = settingsFormat.type;
@@ -220,7 +230,7 @@ in
         wantedBy = [ "multi-user.target" ];
 
         script = ''
-          zitadel start-from-init ${args}
+          zitadel ${cfg.startCommand} ${args}
         '';
 
         serviceConfig = {
