From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/82] nixos/test-driver: fix grammar and typos
Date: Thu, 19 Mar 2026 06:10:16 +0000
Message-ID: <501226.patch.7c821987452e@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/7c821987452e839db817fab5e5613c73b8c7e5bd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/machine/__init__.py  | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 32d5bc79166e..ba32a853e58c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -133,7 +133,7 @@ class QemuStartCommand:
         """A start script from nixos/modules/virtualiation/qemu-vm.nix.
         These Nix commands have the particular characteristic that the
         machine name can be extracted out of them via a regex match.
-        (Admittedly a _very_ implicit contract, evtl. TODO fix)
+        (Admittedly a _very_ implicit contract, TODO fix this eventually.)
         """
         match = re.search("run-(.+)-vm$", self._cmd)
         name = "machine"
@@ -1466,15 +1466,15 @@ class NspawnMachine(BaseMachine):
         else:
             raise RuntimeError(f"Failed to start container {self.name}")
 
-        childs = (
+        children = (
             Path(f"/proc/{systemd_nspawn_pid}/task/{systemd_nspawn_pid}/children")
             .read_text()
             .split()
         )
-        assert len(childs) == 1, (
-            f"Expected exactly one child process for systemd-nspawn, got {childs}"
+        assert len(children) == 1, (
+            f"Expected exactly one child process for systemd-nspawn, got {children}"
         )
-        (child,) = childs
+        (child,) = children
 
         try:
             return int(child)
@@ -1534,7 +1534,7 @@ class NspawnMachine(BaseMachine):
 
         self.pid = self.process.pid
 
-        self.log(f"system-nspawn running (pid {self.pid})")
+        self.log(f"systemd-nspawn running (pid {self.pid})")
 
     def wait_for_shutdown(self) -> None:
         if self.process is None:
