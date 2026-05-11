From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ntfs: install userspace utils for the new NTFS(NTFSPLUS) driver
Date: Mon, 11 May 2026 17:01:19 +0000
Message-ID: <519075.patch.c4bd114baa6f@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075/commits/c4bd114baa6f42e8ad497cee06a888f93d857e25
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/tasks/filesystems/ntfs.nix      | 38 +++++++++++++++----
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 939b86f7d236..4b75c2631f39 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -45,3 +45,5 @@
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
+
+- `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later.
diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
index 8ec839fed7eb..b056e8b654e6 100644
--- a/nixos/modules/tasks/filesystems/ntfs.nix
+++ b/nixos/modules/tasks/filesystems/ntfs.nix
@@ -4,15 +4,37 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 {
-  config =
-    mkIf (config.boot.supportedFilesystems.ntfs or config.boot.supportedFilesystems.ntfs-3g or false)
+  config = lib.mkMerge [
+    (lib.mkIf
+      (
+        (config.boot.supportedFilesystems.ntfs or false && config.boot.kernelPackages.kernelOlder "7.1")
+        || config.boot.supportedFilesystems.ntfs-3g or false
+      )
       {
-
         system.fsPackages = [ pkgs.ntfs3g ];
-
-      };
+      }
+    )
+    (lib.mkIf
+      (
+        (config.boot.supportedFilesystems.ntfs or false && config.boot.kernelPackages.kernelAtLeast "7.1")
+        || config.boot.supportedFilesystems.ntfsplus or false
+      )
+      {
+        system.fsPackages = [ pkgs.ntfsprogs-plus ];
+      }
+    )
+    (lib.mkIf
+      (
+        (
+          config.boot.initrd.supportFilesystems.ntfs or false
+          && config.boot.kernelPackages.kernelAtLeast "7.1"
+        )
+        || config.boot.initrd.supportFilesystems.ntfsplus or false
+      )
+      {
+        boot.initrd.availableKernelModules = [ "ntfs" ];
+      }
+    )
+  ];
 }
