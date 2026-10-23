From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/test-driver: add a timeout for waiting for QEMU to connect
Date: Fri, 23 Oct 2026 08:42:07 +0000
Message-ID: <577715.patch.4c019fbc918f@nixpkgs.nixlore.dev>
In-Reply-To: <577715@nixpkgs.nixlore.dev>
References: <577715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577715/commits/4c019fbc918f2cf3df74af4405293773901398d8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still don't know _why_ it's not connecting, but at least
now we will fail (reasonably) fast if it doesn't instead of
hogging a build slot forever.
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 96dfabcca6e7..742dba8bbf61 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1498,7 +1498,7 @@ class QemuMachine(BaseMachine):
             would block forever if QEMU exits before connecting.
             """
             assert self.process
-            while True:
+            for _ in range(60):
                 readable, _, _ = select.select([sock], [], [], 1.0)
                 if readable:
                     conn, _ = sock.accept()
@@ -1509,8 +1509,11 @@ class QemuMachine(BaseMachine):
                     if self.process.stdout:
                         output = self.process.stdout.read().decode(errors="ignore")
                     raise MachineError(
-                        f"QEMU process exited with code {rc} before connecting to {name} socket.\n{output}"
+                        f"{self.name}: QEMU process exited with code {rc} before connecting to {name} socket.\n{output}"
                     )
+            raise MachineError(
+                f"{self.name}: Timed out waiting for QEMU connection on {name} socket"
+            )
 
         self.monitor = accept_or_fail(monitor_socket, "monitor")
         self.shell = accept_or_fail(shell_socket, "shell")
