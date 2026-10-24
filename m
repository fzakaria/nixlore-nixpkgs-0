From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/test-driver: port to selectors
Date: Sat, 24 Oct 2026 22:07:33 +0000
Message-ID: <578536.patch.f65c49144135@nixpkgs.nixlore.dev>
In-Reply-To: <578536@nixpkgs.nixlore.dev>
References: <578536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578536/commits/f65c491441355de1cf888674ce54a0d25bcb4815
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to bypass whatever nonsense we've been hitting with select.select,
somehow.
---
 .../src/test_driver/machine/__init__.py       | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 4acede7f86da..8e4c73bb5850 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -5,7 +5,7 @@ import os
 import platform
 import queue
 import re
-import select
+import selectors
 import shlex
 import shutil
 import socket
@@ -1335,16 +1335,6 @@ class QemuMachine(BaseMachine):
         Wait for a connection to the guest root shell
         """
 
-        def shell_ready(timeout: dt.timedelta) -> bool:
-            """We sent some data from the backdoor service running on the guest
-            to indicate that the backdoor shell is ready.
-            As soon as we read some data from the socket here, we assume that
-            our root shell is operational.
-            """
-            assert self.shell
-            (ready, _, _) = select.select([self.shell], [], [], timeout.total_seconds())
-            return bool(ready)
-
         if self.connected:
             return
 
@@ -1354,9 +1344,15 @@ class QemuMachine(BaseMachine):
             assert self.shell
 
             tic = time.monotonic()
+            sel = selectors.DefaultSelector()
+            sel.register(self.shell, selectors.EVENT_READ)
 
             for _ in range(10):
-                if shell_ready(timeout=dt.timedelta(seconds=30)):
+                # We sent some data from the backdoor service running on the guest
+                # to indicate that the backdoor shell is ready.
+                # As soon as we read some data from the socket here, we assume that
+                # our root shell is operational.
+                if sel.select(timeout=30):
                     break
                 self.log("Guest root shell did not produce any data yet...")
                 self.log(
@@ -1477,6 +1473,7 @@ class QemuMachine(BaseMachine):
             s = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_STREAM)
             s.bind(str(path))
             s.listen(1)
+            s.setblocking(False)
             return s
 
         monitor_socket = create_socket(clear(self.monitor_path))
@@ -1498,8 +1495,10 @@ class QemuMachine(BaseMachine):
             would block forever if QEMU exits before connecting.
             """
             assert self.process
+            sel = selectors.DefaultSelector()
+            sel.register(sock, selectors.EVENT_READ)
             for _ in range(60):
-                readable, _, _ = select.select([sock], [], [], 1.0)
+                readable = sel.select(1)
                 if readable:
                     conn, _ = sock.accept()
                     return conn
