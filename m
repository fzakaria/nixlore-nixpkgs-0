From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: deprecate start(allow_reboot) for start_and_allow_reboot()
Date: Sun, 27 Sep 2026 16:46:33 +0000
Message-ID: <567558.patch.eef4455bd6f1@nixpkgs.nixlore.dev>
In-Reply-To: <567558@nixpkgs.nixlore.dev>
References: <567558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567558/commits/eef4455bd6f183cde345200eb6df2ca957a04c53
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasoning is that with the introduction of the new machine type & the
common machine super class & its reference documentation generation for
the NixOS manual, the `allow_reboot` arg was no longer documented.
This is because the parent method, without that arg, is now mentioned.

In accordance with the maintainers & to improve the API design, a new
method is introduced, which again gets mentioned by the doc generation,
and the `allow_reboot` arg is deprecated, but still understood.

A warning will be issued when the `allow_reboot` arg is used.

fixes https://github.com/NixOS/nixpkgs/issues/554658
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../src/test_driver/machine/__init__.py       | 24 ++++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5d8cf9b3f983..c22f2e1bc35e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -240,6 +240,8 @@
 
 - The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, `virtualisation.xen.store.package`.
 
+- The `allow_reboot` argument of the `start()` function for QEMU machines of NixOS VM tests has been deprecated. Use the newly introduced `start_and_allow_reboot()` function instead.
+
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index ffc7c7517165..9c4e2b8e1618 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1349,11 +1349,25 @@ class QemuMachine(BaseMachine):
         self.process.stdin.write(chars.encode())
         self.process.stdin.flush()
 
-    def start(self, allow_reboot: bool = False) -> None:
+    def start(self, allow_reboot: bool | None = None) -> None:
         """
         Start the virtual machine. This method is asynchronous --- it does
         not wait for the machine to finish booting.
         """
+        # `allow_reboot` should not be documented,
+        # should be already the case because the doc-gen does not see args of functions
+        # which are only defined on overriding methods but not defined on their base
+        if allow_reboot is not None:
+            # see https://github.com/NixOS/nixpkgs/issues/554658#issuecomment-5456079171
+            warnings.warn(
+                "start(): The 'allow_reboot' argument is deprecated. "
+                "Use 'start_and_allow_reboot()' instead.",
+                DeprecationWarning,
+            )
+
+        self.__start(allow_reboot or False)
+
+    def __start(self, allow_reboot: bool) -> None:
         if self.booted:
             return
 
@@ -1434,6 +1448,14 @@ class QemuMachine(BaseMachine):
 
         self.log(f"QEMU running (pid {self.pid})")
 
+    def start_and_allow_reboot(self) -> None:
+        """
+        Start the virtual machine with rebooting enabled.
+        This allows the machine to be rebooted via `reboot()`.
+        This method is asynchronous --- it does not wait for the machine to finish booting.
+        """
+        self.__start(True)
+
     def shutdown(self) -> None:
         """
         Shut down the machine, waiting for the VM to exit.
