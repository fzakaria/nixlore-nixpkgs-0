From: "ilyusha" <github@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/smartd: run the notify script for systembus-notify alone
Date: Thu, 01 Oct 2026 12:50:33 +0000
Message-ID: <569022.patch.4ab248688b04@nixpkgs.nixlore.dev>
In-Reply-To: <569022@nixpkgs.nixlore.dev>
References: <569022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569022/commits/4ab248688b04eb50402b39131f0626f143f9b6af
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module passes `-M exec` to smartd only when mail, wall or x11 is
enabled. With `notifications.wall.enable = false` and
`notifications.systembus-notify.enable = true`, the notify script
contains the dbus-send call, but smartd never runs the script. A failing
disk then sends no alert.

Add `ns.enable` to the condition. Add a NixOS test that emulates an NVMe
disk, sends the smartd test alert and waits for the D-Bus signal.

Assisted-by: Claude Code:claude-opus-5-5
---
 nixos/modules/services/monitoring/smartd.nix |  2 +-
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/smartd.nix                       | 44 ++++++++++++++++++++
 3 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/smartd.nix

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 4eaf17be76d1..41c3ff055c53 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -61,7 +61,7 @@ let
     ''}
   '';
 
-  notifyOpts = lib.optionalString (nm.enable || nw.enable || nx.enable) (
+  notifyOpts = lib.optionalString (nm.enable || ns.enable || nw.enable || nx.enable) (
     "-m <nomailer> -M exec ${smartdNotify} " + lib.optionalString cfg.notifications.test "-M test "
   );
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a446bad2b517..6270af2d5042 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1697,6 +1697,7 @@ in
   slipshow = runTest ./slipshow.nix;
   slurm = runTest ./slurm.nix;
   slurm-pam = runTest ./slurm-pam.nix;
+  smartd = runTest ./smartd.nix;
   smokeping = runTest ./smokeping.nix;
   snapcast = runTest ./snapcast.nix;
   snapper = runTest ./snapper.nix;
diff --git a/nixos/tests/smartd.nix b/nixos/tests/smartd.nix
new file mode 100644
index 000000000000..7c91c0965cf7
--- /dev/null
+++ b/nixos/tests/smartd.nix
@@ -0,0 +1,44 @@
+{ ... }:
+{
+  name = "smartd";
+
+  nodes.machine = {
+    # QEMU's NVMe controller answers SMART queries, which a virtio disk does not.
+    virtualisation.qemu.options = [
+      "-drive if=none,id=smartnvme,format=raw,file=null-co://"
+      "-device nvme,serial=smartdtest,drive=smartnvme"
+    ];
+
+    services.smartd = {
+      enable = true;
+      autodetect = false;
+      devices = [ { device = "/dev/nvme0"; } ];
+      notifications = {
+        # Send one test alert per device when smartd starts.
+        test = true;
+        systembus-notify.enable = true;
+        # wall is on by default; turn it off so systembus-notify is the only channel.
+        wall.enable = false;
+      };
+    };
+  };
+
+  testScript = ''
+    from datetime import timedelta
+
+    machine.wait_for_unit("multi-user.target")
+
+    # Listen on the system bus before smartd sends its test alert.
+    # The monitor logs its own name signal once it is attached.
+    machine.succeed(
+        "systemd-run --unit=busmon -p StandardOutput=file:/tmp/busmon.log dbus-monitor --system"
+    )
+    machine.wait_until_succeeds("grep -qE 'member=Name(Acquired|Lost)' /tmp/busmon.log")
+
+    machine.succeed("systemctl restart smartd.service")
+    machine.wait_until_succeeds(
+        "grep -q 'Problem detected with disk' /tmp/busmon.log",
+        timeout=timedelta(seconds=60),
+    )
+  '';
+}
