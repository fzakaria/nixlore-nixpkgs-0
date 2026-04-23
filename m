From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Thu, 23 Apr 2026 12:56:00 +0000
Message-ID: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
In-Reply-To: <512771@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771/commits/638e38563fee3fb491f8b34bfec2e960eeec1a0d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move `get_tty_text`, `wait_until_tty_matches`, and `dump_tty_contents`
from `QemuMachine` to `BaseMachine` so they are available on
`NspawnMachine` as well. These methods only use `self.execute()`, which
both machine types implement.

Add `shell_interact()` to `NspawnMachine`, using `pty.spawn` with
`nsenter` to give users an interactive shell inside the container
during interactive test sessions.

Update the manual to reflect that `shell_interact()` works for both
VMs and containers.
---
 ...nning-nixos-tests-interactively.section.md | 28 +++++++++++---
 .../src/test_driver/machine/__init__.py       | 37 +++++++++++++++++++
 2 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 121abd51c804..152c2a94c904 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -41,14 +41,22 @@ back into the test driver command line upon its completion. This allows
 you to inspect the state of the VMs after the test (e.g. to debug the
 test script).
 
-## Shell access to VMs in interactive mode {#sec-nixos-test-shell-access}
+## Shell access in interactive mode {#sec-nixos-test-shell-access}
+
+::: {.warning}
+`shell_interact()` is intended for use in interactive test runs, and in nspawn
+containers in fact are only available in interactive settings.
+:::
 
 The function `<yourmachine>.shell_interact()` grants access to a shell running
-inside a virtual machine. To use it, replace `<yourmachine>` with the name of a
-virtual machine defined in the test, for example: `machine.shell_interact()`.
+inside a virtual machine or container. To use it, replace `<yourmachine>` with
+the name of a machine defined in the test, for example: `machine.shell_interact()`.
 Keep in mind that this shell may not display everything correctly as it is
-running within an interactive Python REPL, and logging output from the virtual
-machine may overwrite input and output from the guest shell:
+running within an interactive Python REPL, and logging output from the machine
+may overwrite input and output from the guest shell.
+
+For QEMU machines, `shell_interact()` connects to the guest's backdoor shell
+via `socat`:
 
 ```py
 >>> machine.shell_interact()
@@ -74,6 +82,16 @@ using:
 Once the connection is established, you can enter commands in the socat terminal
 where socat is running.
 
+For `systemd-nspawn` container machines, `shell_interact()` uses `nsenter` to
+enter the container's namespaces directly via a PTY:
+
+```py
+>>> container.shell_interact()
+container: Terminal is ready:
+sh-5.3# hostname
+container
+```
+
 ## SSH Access for test VMs {#sec-nixos-test-ssh-access}
 
 An SSH-based backdoor to log into machines can be enabled with
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 00876b0e7d1b..c8ef0f18f5dc 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1615,6 +1615,43 @@ class NspawnMachine(BaseMachine):
         )
         return (cp.returncode, cp.stdout)
 
+    def shell_interact(self) -> None:
+        """
+        Allows you to directly interact with the container shell
+        via ``nsenter``. This should only be used during test development,
+        not in production tests.
+        Killing the interactive session with ``Ctrl-d`` or ``Ctrl-c``
+        returns to the test driver.
+        """
+        import pty
+
+        self.start()
+
+        container_pid = self.get_systemd_process
+        nsenter_path = shutil.which("nsenter")
+        assert nsenter_path is not None
+
+        self.log("Terminal is ready:")
+        try:
+            pty.spawn(
+                [
+                    nsenter_path,
+                    "--target",
+                    str(container_pid),
+                    "--mount",
+                    "--uts",
+                    "--ipc",
+                    "--net",
+                    "--pid",
+                    "--cgroup",
+                    "--",
+                    "/bin/sh",
+                    "-l",
+                ]
+            )
+        except KeyboardInterrupt:
+            pass
+
     def _stream_journal(self) -> None:
         assert self.process is not None, "Container not started"
         journal_path = self.state_dir / "var/log/journal"
