From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: do not sync nspawn containers at test end
Date: Sun, 08 Nov 2026 12:17:32 +0000
Message-ID: <584926.patch.b0258e35454b@nixpkgs.nixlore.dev>
In-Reply-To: <584926@nixpkgs.nixlore.dev>
References: <584926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584926/commits/b0258e35454bc6c59cbdf31aa88206d2f4e043f6
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip `sync()` after tests for nspawn containers. `sync()` is not namespaced,
so it waits for the writeback of all disks of the host. On a busy builder it
reached the 900 s timeout of `execute`, and the check failed after the test
script had passed. An nspawn container uses the page cache of the host, so the
host sees its writes without this flush. QEMU machines keep the `sync`, because
the guest has its own page cache.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/lib/test-driver/src/test_driver/driver.py    |  2 +-
 .../src/test_driver/machine/__init__.py            | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 8160b2356751..47ed6c1c0715 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -466,7 +466,7 @@ class Driver:
         self.test_script()
         # TODO: Collect coverage data
         for machine in self.machines:
-            if machine.is_up():
+            if machine.requires_sync() and machine.is_up():
                 machine.execute("sync")
 
     def start_all(self) -> None:
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 15f870526810..199dac3e46d6 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -432,6 +432,9 @@ class BaseMachine(ABC):
     @abstractmethod
     def is_up(self) -> bool: ...
 
+    @abstractmethod
+    def requires_sync(self) -> bool: ...
+
     @abstractmethod
     def start(self) -> None:
         """
@@ -1169,6 +1172,11 @@ class QemuMachine(BaseMachine):
     def is_up(self) -> bool:
         return self.booted and self.connected
 
+    def requires_sync(self) -> bool:
+        # The guest has its own page cache. Without a sync, its dirty pages do
+        # not get to the disk image.
+        return True
+
     def wait_for_monitor_prompt(self) -> str:
         assert self.monitor is not None
         answer = ""
@@ -1936,6 +1944,12 @@ class NspawnMachine(BaseMachine):
     def is_up(self) -> bool:
         return self.process is not None
 
+    def requires_sync(self) -> bool:
+        # The container uses the page cache of the host, thus the host sees its
+        # writes without a sync. sync() is not namespaced: it waits for the
+        # writeback of all disks of the host.
+        return False
+
     @staticmethod
     def _parse_sd_notify(data: bytes) -> tuple[bool, int | None]:
         """Extract readiness and the leader PID from an `sd_notify` datagram.
