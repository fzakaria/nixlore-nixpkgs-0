From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: don't fail if machine isn't ready after 60s
Date: Fri, 06 Nov 2026 15:41:25 +0000
Message-ID: <584058.patch.738cd5e3a96d@nixpkgs.nixlore.dev>
In-Reply-To: <584058@nixpkgs.nixlore.dev>
References: <584058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584058/commits/738cd5e3a96da17383ebf75b9e15414a5a363a9d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is too aggressive. E.g. `nixosTests.gitlab` sometimes takes more
than that.

This was an attempt to work around some instability in starting up the
test that got fixed[1]. This still terminates due to `globalTimeout`. To
make sure it can be traced back to this error then, we now log a warning
every ~30s.

[1] 0d3c8369631a66ea6b3361a40fc37871f39dc3dd
---
 .../test-driver/src/test_driver/machine/__init__.py   | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index b0a0ea1ac100..33c80ba2b2e9 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1571,7 +1571,8 @@ class QemuMachine(BaseMachine):
             assert self.process
             sel = selectors.DefaultSelector()
             sel.register(sock, selectors.EVENT_READ)
-            for _ in range(60):
+            attempts = 0
+            while True:
                 readable = sel.select(1)
                 if readable:
                     conn, _ = sock.accept()
@@ -1584,9 +1585,11 @@ class QemuMachine(BaseMachine):
                     raise MachineError(
                         f"{self.name}: QEMU process exited with code {rc} before connecting to {name} socket.\n{output}"
                     )
-            raise MachineError(
-                f"{self.name}: Timed out waiting for QEMU connection on {name} socket"
-            )
+                attempts += 1
+                if attempts % 30 == 0:
+                    self.logger.warning(
+                        f"{self.name}: still waiting for QEMU connection on {name} socket (attempts={attempts})"
+                    )
 
         self.monitor = accept_or_fail(monitor_socket, "monitor")
         self.shell = accept_or_fail(shell_socket, "shell")
