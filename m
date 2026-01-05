From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adb: drop
Date: Mon, 05 Jan 2026 11:12:52 +0000
Message-ID: <477112.patch.d037468346df@nixpkgs.nixlore.dev>
In-Reply-To: <477112@nixpkgs.nixlore.dev>
References: <477112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477112/commits/d037468346dfcd4057d5aaf5ecfac9c10a253fa8
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix  |  1 -
 nixos/modules/programs/adb.nix | 28 ----------------------------
 nixos/modules/rename.nix       |  7 +++++++
 3 files changed, 7 insertions(+), 29 deletions(-)
 delete mode 100644 nixos/modules/programs/adb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953444abe586..ad943c98fc9b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -160,7 +160,6 @@
   ./misc/wordlist.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
-  ./programs/adb.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
   ./programs/appgate-sdp.nix
diff --git a/nixos/modules/programs/adb.nix b/nixos/modules/programs/adb.nix
deleted file mode 100644
index 4ae2569049ed..000000000000
--- a/nixos/modules/programs/adb.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  meta.maintainers = [ lib.maintainers.mic92 ];
-
-  ###### interface
-  options = {
-    programs.adb = {
-      enable = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = ''
-          Whether to configure system to use Android Debug Bridge (adb).
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-  config = lib.mkIf config.programs.adb.enable {
-    environment.systemPackages = [ pkgs.android-tools ];
-  };
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 1f01c20575c3..0a661c984c2c 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -63,6 +63,13 @@ in
       "networking"
       "wicd"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule
+      [
+        "programs"
+        "adb"
+      ]
+      "This option is no longer needed as systemd 258 handles uaccess rules automatically. Please add `pkgs.android-tools` to your system packages to get the adb command."
+    )
     (mkRemovedOptionModule [
       "programs"
       "cardboard"
