From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nextcloud: add fileBackup contract consumer
Date: Tue, 19 May 2026 20:35:47 +0000
Message-ID: <522054.patch.eb5255186d19@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/eb5255186d1976ba7a7339585c3649d1c5ff8509
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a35f32f594ef..f9bf20c6a4a6 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1188,6 +1188,41 @@ in
     };
 
     imaginary.enable = lib.mkEnableOption "Imaginary";
+
+    fileBackupContract.input = {
+      user = lib.mkOption {
+        description = ''
+          As which user the backup should run.
+        '';
+        type = lib.types.str;
+        default = "nextcloud";
+      };
+
+      sourceDirectories = lib.mkOption {
+        description = ''
+          Directories to backup.
+        '';
+        type = lib.types.nonEmptyListOf lib.types.str;
+        default = [
+          cfg.home
+          datadir
+        ];
+        defaultText = [
+          "config.services.nextcloud.home"
+          "config.services.nextcloud.datadir"
+        ];
+      };
+
+      excludePatterns = lib.mkOption {
+        description = ''
+          File patterns to exclude.
+        '';
+        type = lib.types.listOf lib.types.str;
+        default = [
+          "*.rnd"
+        ];
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable (
