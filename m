From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Sat, 24 Oct 2026 09:14:45 +0000
Message-ID: <578221.patch.6d80664ae6ec@nixpkgs.nixlore.dev>
In-Reply-To: <578221@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221/commits/6d80664ae6ecba20989cce5246a5a7114593e6c8
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sets TimeoutSec=infinity on bcachefs mount units, which is relevant
for fsck runs inside initrd.
---
 nixos/modules/tasks/filesystems/bcachefs.nix |  7 +++++++
 nixos/tests/installer.nix                    | 12 ++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 951e0ff54930..5bb5c3ab3dfc 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -215,6 +215,13 @@ in
         ];
 
         boot.initrd.systemd.packages = [ cfg.package ];
+        # Link bcachefs-mount-generator to set TimeoutSec=infinity on mounts.
+        # Versions before 1.39.7 don't read $SYSTEMD_SYSROOT_FSTAB, so they
+        # would find no filesystems in our initrd.
+        boot.initrd.systemd.contents = lib.mkIf (lib.versionAtLeast cfg.package.version "1.39.7") {
+          "/etc/systemd/system-generators/bcachefs-mount-generator".source =
+            "${cfg.package}/lib/systemd/system-generators/bcachefs-mount-generator";
+        };
         boot.initrd.systemd.services = lib.mapAttrs' (mkUnits "/sysroot") bootFs;
       })
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 39dabce8fd19..2fbf713c8357 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1663,6 +1663,18 @@ in
         "mount /dev/vda1 /mnt/boot",
       )
     '';
+
+    extraConfig = ''
+      testing.initrdBackdoor = true;
+    '';
+
+    # bcachefs-mount-generator must have lifted the mount timeout of the root.
+    postBootCommands = ''
+      target.wait_for_unit("sysroot.mount")
+      timeout = target.succeed("systemctl show --property=TimeoutUSec --value sysroot.mount").strip()
+      assert timeout == "infinity", f"sysroot.mount has TimeoutUSec={timeout}"
+      target.switch_root()
+    '';
   };
 
   bcachefsEncrypted = mkBcachefsEncryptedTest { };
