From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: add option for rebooting using kexec
Date: Sun, 28 Jun 2026 17:56:32 +0000
Message-ID: <536384.patch.84e0d92791a0@nixpkgs.nixlore.dev>
In-Reply-To: <536384@nixpkgs.nixlore.dev>
References: <536384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536384/commits/84e0d92791a066404dbce754c8bc53cc371c8984
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/tasks/auto-upgrade.nix          | 29 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2eaea67378bb..44ee70a5ac97 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -200,6 +200,8 @@
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
+- `system.autoUpgrade.kexecReboot` added to allow for faster reboots using kexec.
+
 - The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
 - `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 7028c0be444d..f21cf03f3225 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -114,6 +114,19 @@ in
         '';
       };
 
+      kexecReboot = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Reboot the system using kexec. This can reduce reboot times by skipping
+          firmware (BIOS/UEFI).
+          ::: {.note}
+          Kexec might not work correctly on some hardware (like PCIe devices e.g. GPUs).
+          If in doubt test if the machine reboots correctly by running {command}`systemctl start kexec.target --job-mode=replace-irreversibly --no-block`.
+          :::
+        '';
+      };
+
       randomizedDelaySec = lib.mkOption {
         default = "0";
         type = lib.types.str;
@@ -212,6 +225,12 @@ in
           The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.
         '';
       }
+      {
+        assertion = cfg.kexecReboot -> cfg.allowReboot;
+        message = ''
+          The option 'system.autoUpgrade.kexecReboot = true' requires 'system.autoUpgrade.allowReboot = true'.
+        '';
+      }
     ];
 
     system.autoUpgrade.flags = (
@@ -263,6 +282,14 @@ in
           date = "${pkgs.coreutils}/bin/date";
           readlink = "${pkgs.coreutils}/bin/readlink";
           shutdown = "${config.systemd.package}/bin/shutdown";
+          reboot =
+            if cfg.kexecReboot then
+              # see man systemctl(5) kexec. using systemctl kexec won't work for systems that use UKIs
+              # as systemd won't find the kernel image, which gets loaded by `prepare-kexec.service`,
+              # which is a dependency of kexec.target
+              "${config.systemd.package}/bin/systemctl start kexec.target --job-mode=replace-irreversibly --no-block"
+            else
+              "${shutdown} -r +1";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
         in
         if cfg.allowReboot then
@@ -303,7 +330,7 @@ in
                 echo "Outside of configured reboot window, skipping."
             ''}
             else
-              ${shutdown} -r +1
+               ${reboot}
             fi
           ''
         else
