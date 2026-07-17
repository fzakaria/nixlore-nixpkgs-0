From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/test-driver: wait for X in nspawn
Date: Fri, 17 Jul 2026 22:48:44 +0000
Message-ID: <543078.patch.edfb099b5b21@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/edfb099b5b21dd8a012032cae8971c7486a42b96
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait_for_x() is only implemented by QemuMachine, so an nspawn test that
uses it fails type checking with:

    NspawnMachine has no attribute wait_for_x

Provide a backend-neutral implementation that probes the X root window.
Keep QEMU's existing graphical-target check as its override.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 .../src/test_driver/machine/__init__.py           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 7c53a45e6d0c..03e2b1cb5b3a 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1507,6 +1507,8 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_x")
 
+        # Keep this separate from nspawn's authenticated X probe: QEMU tests may
+        # install the session user's Xauthority cookie only after this returns.
         def check_x(_last_try: bool) -> bool:
             cmd = (
                 "journalctl -b SYSLOG_IDENTIFIER=systemd | "
@@ -1652,6 +1654,19 @@ class NspawnMachine(BaseMachine):
 
         self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
 
+    def wait_for_x(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
+        """
+        Wait until it is possible to connect to the X server.
+        """
+        _warn_if_numeric_duration(timeout, "wait_for_x")
+
+        def check_x(_last_try: bool) -> bool:
+            status, _ = self.execute("xwininfo -root >/dev/null 2>&1")
+            return status == 0
+
+        with self.nested("waiting for the X11 server"):
+            retry(check_x, as_timedelta(timeout))
+
     def ssh_backdoor_command(self) -> str:
         # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
         socket_path = f"/run/systemd/nspawn/unix-export/{self.name}/ssh"
