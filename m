From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: talk to the backdoor over a virtio serial port
Date: Sun, 22 Nov 2026 14:07:50 +0000
Message-ID: <591743.patch.14c6f6df86fb@nixpkgs.nixlore.dev>
In-Reply-To: <591743@nixpkgs.nixlore.dev>
References: <591743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591743/commits/14c6f6df86fb00bf3d6c196d6b26bac370026107
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `virtconsole` on `/dev/hvc0` would drop data if not consumed quickly
enough by the driver.

> we should be queuing data to send later for the
> console devices too rather than silently dropping
> console data on EAGAIN. The Linux virtio-console
> hvc driver though does sends with spinlocks held,
> so if we enable throttling that'll stall the entire
> guest kernel, not merely the process writing to the
> console.
-- https://gitlab.com/qemu-project/qemu/-/blob/v11.1.2/hw/char/virtio-console.c#L78-96

So our use case can not be reconciled with the console use case, and needs
a different device type: a plain `virtserialport`.
Now this does not come with tty behavior attached, and some commands like
`docker run -it` require that, so we add `script` in-between.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |  3 +-
 .../src/test_driver/machine/__init__.py       |  6 +-
 .../modules/testing/test-instrumentation.nix  | 63 +++++++++++------
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nixos-test-driver/backdoor.nix    | 68 +++++++++++++++++++
 5 files changed, 118 insertions(+), 23 deletions(-)
 create mode 100644 nixos/tests/nixos-test-driver/backdoor.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 3b7a3b31f544..982d449671d6 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,7 +16,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The NixOS test driver talks to the guest's root shell over the virtio serial port `/dev/virtio-ports/org.nixos.test.backdoor` instead of the virtio console `/dev/hvc0`, to solve a data loss problem affecting the `machine.{execute,succeed,...}` functions under load or with large outputs, causing hangs and errors due to the missing data.
+  Units that refer to `dev-hvc0.device` for the backdoor need `dev-virtio\x2dports-org.nixos.test.backdoor.device` instead.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 54e35c7ecf38..17f0a2b4dda5 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -301,8 +301,10 @@ class QemuStartCommand:
         # qemu options
         qemu_opts = (
             " -device virtio-serial"
-            # Note: virtconsole will map to /dev/hvc0 in Linux guests
-            " -device virtconsole,chardev=shell"
+            # QEMU holds the guest's writes to this port until the test driver
+            # reads them. The guest's udev links it as
+            # /dev/virtio-ports/org.nixos.test.backdoor.
+            " -device virtserialport,chardev=shell,name=org.nixos.test.backdoor"
             " -device virtio-rng-pci"
             " -serial stdio"
         )
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index bfb0c647b062..8d09df4b1411 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -1,11 +1,12 @@
 # This module allows the test driver to connect to the virtual machine
-# via a root shell attached to a virtio console.
+# via a root shell attached to a virtio serial port.
 
 {
   options,
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -16,13 +17,40 @@ let
 
   qemu-common = import ../../lib/qemu-common.nix { inherit (pkgs) lib stdenv; };
 
+  # Named by the test driver's `-device virtserialport`, linked here by udev
+  backdoorPort = "/dev/virtio-ports/org.nixos.test.backdoor";
+
+  # Set up the test backdoor
+  # This is run in `script` so that it has a tty on stdio
+  backdoorShell = pkgs.writeScript "backdoor-shell" ''
+    #!${pkgs.bashNonInteractive}/bin/bash
+    # Keep stderr out of the output the test driver reads.
+    exec 2> /dev/${qemu-common.qemuSerialDevice}
+    stty raw -echo # prevent nl -> cr/nl conversion
+    # The following line is essential since it signals to
+    # the test driver that the shell is ready.
+    # See: the connect method in the Machine class.
+    echo "Spawning backdoor root shell..."
+    # Passing the terminal device makes bash run non-interactively.
+    # Otherwise we get errors on the terminal because bash tries to
+    # set up things like job control.
+    # Note: calling bash explicitly here instead of sh makes sure that
+    # we can also run non-NixOS guests during tests. This, however, is
+    # mostly futureproofing as the test instrumentation is still very
+    # tightly coupled to NixOS.
+    # SHELL was set for `script` only; this script's caller. Bash sets it
+    # from root's passwd entry when it is unset.
+    unset SHELL
+    PS1="" exec ${pkgs.bashNonInteractive}/bin/bash --norc /dev/tty
+  '';
+
   backdoorService = {
     requires = [
-      "dev-hvc0.device"
+      "${utils.escapeSystemdPath backdoorPort}.device"
       "dev-${qemu-common.qemuSerialDevice}.device"
     ];
     after = [
-      "dev-hvc0.device"
+      "${utils.escapeSystemdPath backdoorPort}.device"
       "dev-${qemu-common.qemuSerialDevice}.device"
     ];
     script = ''
@@ -52,22 +80,16 @@ let
       export PAGER=
 
       cd /tmp
-      exec < /dev/hvc0 > /dev/hvc0
+      # Linux allows one open of the port at a time, so stdin and stdout
+      # share one read-write open.
+      exec 0<> ${backdoorPort} 1>&0
       while ! exec 2> /dev/${qemu-common.qemuSerialDevice}; do sleep 0.1; done
       echo "connecting to host..." >&2
-      stty -F /dev/hvc0 raw -echo # prevent nl -> cr/nl conversion
-      # The following line is essential since it signals to
-      # the test driver that the shell is ready.
-      # See: the connect method in the Machine class.
-      echo "Spawning backdoor root shell..."
-      # Passing the terminal device makes bash run non-interactively.
-      # Otherwise we get errors on the terminal because bash tries to
-      # setup things like job control.
-      # Note: calling bash explicitly here instead of sh makes sure that
-      # we can also run non-NixOS guests during tests. This, however, is
-      # mostly futureproofing as the test instrumentation is still very
-      # tightly coupled to NixOS.
-      PS1="" exec ${pkgs.bashNonInteractive}/bin/bash --norc /dev/hvc0
+      # The port is not a terminal. `script` relays it to a pty, which
+      # becomes the shell's stdin and controlling terminal. `script` runs
+      # its command line with `$SHELL -c`, hence a single path and SHELL.
+      export SHELL=${pkgs.bashNonInteractive}/bin/bash
+      exec ${pkgs.util-linux}/bin/script --quiet --echo never /dev/null -- ${backdoorShell}
     '';
     serviceConfig.KillSignal = "SIGHUP";
   };
@@ -108,7 +130,7 @@ in
       {
         assertion = config.boot.isContainer -> !cfg.backdoor;
         message = ''
-          `testing.backdoor` uses virtio console, which does not work with
+          `testing.backdoor` uses a virtio serial port, which does not work with
           containers (we use `nsenter` instead).
         '';
       }
@@ -176,15 +198,16 @@ in
 
         storePaths = [
           "${pkgs.coreutils}/bin/env"
+          "${pkgs.util-linux}/bin/script"
+          backdoorShell
         ];
       })
     ];
 
     # Prevent agetty from being instantiated on the serial device, since it
     # interferes with the backdoor (writes to it will randomly fail
-    # with EIO).  Likewise for hvc0.
+    # with EIO).
     systemd.services."serial-getty@${qemu-common.qemuSerialDevice}".enable = false;
-    systemd.services."serial-getty@hvc0".enable = false;
 
     # Only set these settings when the options exist. Some tests (e.g. those
     # that do not specify any nodes, or an empty attr set as nodes) will not
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 86b72c45f57a..e793f1a86c28 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -197,6 +197,7 @@ in
     busybox = runTest ./nixos-test-driver/busybox.nix;
     ssh-backdoor = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/ssh-backdoor.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
+    backdoor = runTest ./nixos-test-driver/backdoor.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
diff --git a/nixos/tests/nixos-test-driver/backdoor.nix b/nixos/tests/nixos-test-driver/backdoor.nix
new file mode 100644
index 000000000000..3176d0cc90f1
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/backdoor.nix
@@ -0,0 +1,68 @@
+# Run with: nix-build -A nixosTests.nixos-test-driver.backdoor
+{
+  name = "nixos-test-driver.backdoor";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Backdoor is unaffected by root shell choice
+      users.users.root.shell = "${pkgs.shadow}/bin/nologin";
+    };
+
+  testScript = ''
+    import os
+    import socket
+    import time
+
+    machine.wait_for_unit("multi-user.target")
+
+    class DelayedFirstRecv(socket.socket):
+        """A socket that waits 5s on first read."""
+
+        waited = False
+
+        def recv(self, bufsize: int, flags: int = 0) -> bytes:
+            if not self.waited:
+                self.waited = True
+                time.sleep(5)
+            return super().recv(bufsize, flags)
+
+    with subtest("output arrives whole when the driver is slow to read it"):
+        # 1 MB of output, base64-encoded, is several times what the socket
+        # buffers hold, and the guest writes it well within the 5 s.
+        size = 1_000_000
+        shell = machine.shell
+        assert shell is not None
+
+        # Slow the first backdoor read, to trigger the data loss that would be
+        # caused by QEMU `virtconsole` if used for this.
+        slow = DelayedFirstRecv(fileno=os.dup(shell.fileno()))
+        # If we were to regress, make it fail quickly using timeout
+        slow.settimeout(60)
+        machine.shell = slow
+        try:
+            out = machine.succeed(f"head -c {size} /dev/zero | tr '\\0' x")
+            assert slow.waited, "the driver read the shell without calling recv"
+        finally:
+            machine.shell = shell
+            # settimeout sets the non-blocking flag, which `slow` and `shell`
+            # share; restore it so as not to confuse the test driver.
+            slow.settimeout(None)
+            slow.close()
+        assert out == "x" * size, f"got {len(out)} of {size} bytes, or bytes other than x"
+
+    with subtest("commands run with a terminal on stdin"):
+        machine.succeed("test -t 0")
+        machine.succeed(": < /dev/tty")
+        machine.succeed(": < /dev/stdin")
+
+    with subtest("commands see root's login shell as SHELL"):
+        out = machine.succeed("echo $SHELL")
+        assert out.endswith("/bin/nologin\n"), f"got {out!r}"
+
+    with subtest("stderr goes to the serial console, not the output"):
+        out = machine.succeed("echo stderr-of-a-command >&2; echo out")
+        assert out == "out\n", f"got {out!r}"
+        machine.wait_for_console_text("stderr-of-a-command")
+  '';
+}
