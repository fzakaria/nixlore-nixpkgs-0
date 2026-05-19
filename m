From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] home-assistant: add fileBackup contract consumer
Date: Tue, 19 May 2026 20:35:48 +0000
Message-ID: <522054.patch.52fdc3d367e6@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/52fdc3d367e62ff2d262bd2a6be95030107eab32
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/home-assistant.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 99858a55bb6e..229f15b4645c 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -814,6 +814,29 @@ in
           "template"
         ]
     );
+
+    fileBackupContract.input = {
+      user = lib.mkOption {
+        description = ''
+          As which user the backup should run.
+        '';
+        type = lib.types.str;
+        default = "hass";
+      };
+
+      sourceDirectories = lib.mkOption {
+        description = ''
+          Directories to backup.
+        '';
+        type = lib.types.nonEmptyListOf lib.types.str;
+        default = [
+          cfg.configDir
+        ];
+        defaultText = [
+          "config.services.home-assistant.configDir"
+        ];
+      };
+    };
   };
 
   config = mkIf cfg.enable {
