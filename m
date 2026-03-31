From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zram-generator: do not restart on switch
Date: Tue, 31 Mar 2026 21:12:48 +0000
Message-ID: <505466.patch.155d0d53efe2@nixpkgs.nixlore.dev>
In-Reply-To: <505466@nixpkgs.nixlore.dev>
References: <505466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505466/commits/155d0d53efe212d38a111f634f2a2103b5f3336b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting systemd-zram-setup@ does swapoff -> reset -> reconfigure ->
swapon. This is undesirable:

- swapoff can push a loaded system into OOM.
- The reset races with udev still holding /dev/zramN open after swapoff;
  the kernel rejects it with EBUSY (disk_openers > 0), leaving the
  device initialized so ExecStart then fails to write
  comp_algorithm/disksize (systemd/zram-generator#226).

The unit only "changes" because store paths in the drop-in churn, so
just keep the device across switches. Actual config changes can be
applied with a reboot or manual restart.

(cherry picked from commit 64c17862866c75117159a8c360f09db851104350)
---
 nixos/modules/services/system/zram-generator.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/zram-generator.nix b/nixos/modules/services/system/zram-generator.nix
index 7eb3fdda46d3..afdb8d86e831 100644
--- a/nixos/modules/services/system/zram-generator.nix
+++ b/nixos/modules/services/system/zram-generator.nix
@@ -36,7 +36,18 @@ in
     ];
 
     systemd.packages = [ cfg.package ];
-    systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
+    systemd.services."systemd-zram-setup@" = {
+      path = [ pkgs.util-linux ]; # for mkswap
+      # Restart on switch does swapoff -> reset -> reconfigure -> swapon.
+      # Besides risking OOM when swap is in use, the reset races with udev
+      # still holding /dev/zramN open after swapoff: the kernel rejects the
+      # reset with EBUSY (disk_openers > 0), the device stays initialized,
+      # and the following ExecStart fails to write comp_algorithm/disksize
+      # (systemd/zram-generator#226). The unit only "changes" due to store
+      # path churn, so keep the device across switches; real config changes
+      # need a reboot or manual restart.
+      restartIfChanged = false;
+    };
 
     environment.etc."systemd/zram-generator.conf".source =
       settingsFormat.generate "zram-generator.conf" cfg.settings;
