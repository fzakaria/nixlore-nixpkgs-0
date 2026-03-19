From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/82] nixos/test-driver: rename machine properties to machines_{qemu,nspawn}
Date: Thu, 19 Mar 2026 06:10:21 +0000
Message-ID: <501226.patch.4cd741305103@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/4cd7413051031311beb7177615eec9fdca45fd26
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 0e665d608700..8fce372eec9c 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -69,8 +69,8 @@ class Driver:
 
     tests: str
     vlans: list[VLan]
-    vm_machines: list[QemuMachine]
-    container_machines: list[NspawnMachine]
+    machines_qemu: list[QemuMachine]
+    machines_nspawn: list[NspawnMachine]
     polling_conditions: list[PollingCondition]
     global_timeout: int
     race_timer: threading.Timer
@@ -106,7 +106,7 @@ class Driver:
 
         self.polling_conditions = []
 
-        self.vm_machines = [
+        self.machines_qemu = [
             QemuMachine(
                 name=name,
                 start_command=vm_start_script,
@@ -124,7 +124,7 @@ class Driver:
         if len(container_start_scripts) > 0:
             self._init_nspawn_environment()
 
-        self.container_machines = [
+        self.machines_nspawn = [
             NspawnMachine(
                 name=name,
                 start_command=container_start_script,
@@ -188,7 +188,7 @@ class Driver:
 
     @property
     def machines(self) -> list[QemuMachine | NspawnMachine]:
-        machines = self.vm_machines + self.container_machines
+        machines = self.machines_qemu + self.machines_nspawn
         # Sort the machines by name for consistency with `nodesAndContainers` in <nixos/lib/testing/network.nix>.
         machines.sort(key=lambda machine: machine.name)
         return machines
@@ -228,8 +228,8 @@ class Driver:
         general_symbols = dict(
             start_all=self.start_all,
             test_script=self.test_script,
-            vm_machines=self.vm_machines,
-            container_machines=self.container_machines,
+            machines_qemu=self.machines_qemu,
+            machines_nspawn=self.machines_nspawn,
             vlans=self.vlans,
             driver=self,
             log=self.logger,
