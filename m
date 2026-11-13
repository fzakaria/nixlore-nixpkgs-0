From: "David Vornholt" <david@vornholt.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/udisks2: test formatting and relabeling exFAT
Date: Fri, 13 Nov 2026 14:01:06 +0000
Message-ID: <587692.patch.33a597feef7f@nixpkgs.nixlore.dev>
In-Reply-To: <587692@nixpkgs.nixlore.dev>
References: <587692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587692/commits/33a597feef7f134b78c37f817658d26fcde234c4
X-GitHub-Login: davidvornholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relabeling exFAT needs tune.exfat from exfatprogs, which udisks
lacked until the previous commit.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/udisks2.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
index 91ecc8cc3c03..6410c7cd42d7 100644
--- a/nixos/tests/udisks2.nix
+++ b/nixos/tests/udisks2.nix
@@ -67,6 +67,22 @@ in
     machine.send_monitor_command("device_del stick")
     machine.wait_until_fails("udisksctl info -b /dev/sda1")
     machine.fail("[ -e /dev/sda ]")
+
+    # Format a blank disk as exFAT and relabel it, which needs tune.exfat.
+    machine.succeed("truncate -s 64M /tmp/exfat.img")
+    loop = machine.succeed("losetup --find --show /tmp/exfat.img").strip()
+    loop_object = "/org/freedesktop/UDisks2/block_devices/" + loop.removeprefix("/dev/")
+    machine.wait_until_succeeds(f"udisksctl info -b {loop}")
+    machine.succeed(
+        f"busctl call org.freedesktop.UDisks2 {loop_object}"
+        " org.freedesktop.UDisks2.Block Format 'sa{sv}' exfat 1 label s EXFAT"
+    )
+    machine.wait_until_succeeds(f"udisksctl info -b {loop} | grep 'IdLabel:.*EXFAT'")
+    machine.succeed(
+        f"busctl call org.freedesktop.UDisks2 {loop_object}"
+        " org.freedesktop.UDisks2.Filesystem SetLabel 'sa{sv}' RENAMED 0"
+    )
+    machine.wait_until_succeeds(f"udisksctl info -b {loop} | grep 'IdLabel:.*RENAMED'")
   '';
 
 }
