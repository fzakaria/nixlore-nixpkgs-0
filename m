From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/61] nixos/fs/envfs: Drop systemd stage 1 condition
Date: Mon, 12 Oct 2026 01:05:59 +0000
Message-ID: <573038.patch.1a0211175150@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/1a021117515037333d8646dea5ab756af0d74dd8
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/envfs.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
index 6c16008e72c0..ceaab153c390 100644
--- a/nixos/modules/tasks/filesystems/envfs.nix
+++ b/nixos/modules/tasks/filesystems/envfs.nix
@@ -75,13 +75,12 @@ in
     system.activationScripts.usrbinenv = lib.mkForce "";
     system.activationScripts.binsh = lib.mkForce "";
 
-    # Disabling the activation scripts above prevents the creation of 2
-    # directories, which would normally be created just before switch-root at
-    # stage1. This causes problems when systemd is used in the initrd.
-    #
-    # This only affects fresh installations or systems using impermanence/tmpfs
-    # root, where these directories don't persist from a previous activation.
-    boot.initrd.systemd.tmpfiles.settings = lib.mkIf config.boot.initrd.systemd.enable {
+    # Disabling the activation scripts above prevents the creation of
+    # 2 directories, which would normally be created just before
+    # switch-root at stage1. This only affects fresh installations or
+    # systems using impermanence/tmpfs root, where these directories
+    # don't persist from a previous activation.
+    boot.initrd.systemd.tmpfiles.settings = {
       "50-envfs" = {
         # During switch-root, systemd's base_filesystem_create_fd() creates an
         # empty /usr. Later at stage2, systemd initialize_runtime() checks
