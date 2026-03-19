From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/82] nixos/test-driver: exponential backoff and logging for nspawn startup
Date: Thu, 19 Mar 2026 06:10:40 +0000
Message-ID: <501226.patch.3dc77ba2b11f@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/3dc77ba2b11f30c3d32ced5f7266c08f838b3652
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the driver used a constant 50ms sleep while polling the
nspawn socket. This replaces it with:
1. An exponential backoff (10ms to 500ms) to reduce CPU churn while
   remaining responsive.
2. Periodic logging (every 10s) to provide visibility during slow
   container startups.
---
 .../src/test_driver/machine/__init__.py          | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 09729f58dba1..bd020818c529 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1468,11 +1468,24 @@ class NspawnMachine(BaseMachine):
         container_pid: int | None = None
         is_ready = False
 
+        start_time = time.monotonic()
+        last_warning = start_time
+        delay = 0.01
+        max_delay = 0.5
+
         while not is_ready or container_pid is None:
             # Poll the socket until we have the container leader PID
             if self.process.poll() is not None:
                 raise MachineError("systemd-nspawn process exited unexpectedly")
 
+            # Print periodic warnings every 10s so the user knows we aren't deadlocked
+            now = time.monotonic()
+            if now - last_warning > 10.0:
+                self.log(
+                    f"still waiting for container '{self.name}' to reach ready state..."
+                )
+                last_warning = now
+
             # Poll and update our local tracking variables
             ready_now, pid_now = self._poll_socket()
             if ready_now:
@@ -1481,7 +1494,8 @@ class NspawnMachine(BaseMachine):
                 container_pid = pid_now
 
             if not (is_ready and container_pid):
-                time.sleep(0.05)
+                time.sleep(delay)
+                delay = min(delay * 2, max_delay)
 
         return container_pid
 
