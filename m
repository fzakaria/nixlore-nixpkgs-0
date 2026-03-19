From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/82]_nixos/test-driver:_implement_container=E2=86=94VM?= =?utf-8?q?_networking?=
Date: Thu, 19 Mar 2026 06:10:17 +0000
Message-ID: <501226.patch.070240581077@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/0702405810774722a4cb70ec55ad9a6336438ec4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/vlan.py    | 13 +++++++++++++
 .../run-nspawn/src/run_nspawn/__init__.py        | 11 +++++++++++
 nixos/tests/test-containers.nix                  | 16 +++++++++++-----
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
index 89ca33165b4d..eed66dcd13cb 100644
--- a/nixos/lib/test-driver/src/test_driver/vlan.py
+++ b/nixos/lib/test-driver/src/test_driver/vlan.py
@@ -50,6 +50,8 @@ class VLan:
     pid: int
     fd: io.TextIOBase
 
+    plug_process: subprocess.Popen
+
     logger: AbstractLogger
 
     def __repr__(self) -> str:
@@ -58,6 +60,7 @@ class VLan:
     def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
         self.nr = nr
         self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
+        self.tap_name = f"vde-tap{self.nr}"
         self.logger = logger
 
         # TODO: don't side-effect environment here
@@ -114,6 +117,13 @@ class VLan:
             if "1000 Success" in line:
                 break
 
+        # This is needed to allow systemd-nspawn containers to communicate
+        # with VMs connected to the VLAN.
+        self.logger.info(f"creating tap interface {self.tap_name}")
+        self.plug_process = subprocess.Popen(
+            ["vde_plug2tap", "-s", self.socket_dir, self.tap_name],
+        )
+
         assert (self.socket_dir / "ctl").exists(), "cannot start vde_switch"
 
         self.logger.info(f"running vlan (pid {self.pid}; ctl {self.socket_dir})")
@@ -122,4 +132,7 @@ class VLan:
         self.logger.info(f"kill vlan (pid {self.pid})")
         assert self.process.stdin is not None
         self.process.stdin.close()
+        if self.plug_process:
+            self.plug_process.terminate()
+            self.plug_process.wait()
         self.process.terminate()
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index d6fe8f4958fc..ed292912d16d 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -68,7 +68,9 @@ def ensure_vlan_bridge(vlan: int) -> typing.Generator[str, None, None]:
     ipv6_addr = f"2001:db8:{vlan}::fe/64"
 
     bridge_name = f"br{vlan}"
+    tap_name = f"vde-tap{vlan}"
     bridge_path = Path("/sys/class/net") / bridge_name
+    tap_path = Path("/sys/class/net") / tap_name
     try:
         # To avoid racing against other nspawn containers that also
         # need this vlan, grab an exclusive lock.
@@ -80,6 +82,15 @@ def ensure_vlan_bridge(vlan: int) -> typing.Generator[str, None, None]:
                 run_ip("addr", "add", ipv4_addr, "dev", bridge_name)
                 run_ip("addr", "add", ipv6_addr, "dev", bridge_name)
 
+            if tap_path.exists():
+                logger.info(f"attaching {tap_name} to {bridge_name}")
+                run_ip("link", "set", tap_name, "master", bridge_name)
+                run_ip("link", "set", tap_name, "up")
+            else:
+                logger.warning(
+                    f"TAP {tap_name} not found; container will be isolated from VDE"
+                )
+
         yield bridge_name
     finally:
         # To avoid racing against other nspawn containers that also
diff --git a/nixos/tests/test-containers.nix b/nixos/tests/test-containers.nix
index b5db58658891..94877e2d62fb 100644
--- a/nixos/tests/test-containers.nix
+++ b/nixos/tests/test-containers.nix
@@ -67,10 +67,16 @@
     n1.wait_for_unit("network-online.target")
     n2.wait_for_unit("network-online.target")
 
-    # <<< # Confirm containers and nodes in the same vlan can talk to each other.
-    # <<< c1.succeed("ping -c 1 n1")
-    # <<< n1.succeed("ping -c 1 c1")
-    # <<< c2.succeed("ping -c 1 n2")
-    # <<< n2.succeed("ping -c 1 c2")
+    # Confirm containers and nodes in the same vlan can talk to each other.
+    c1.succeed("ping -c 1 n1")
+    n1.succeed("ping -c 1 c1")
+    c2.succeed("ping -c 1 n2")
+    n2.succeed("ping -c 1 c2")
+
+    # Confirm containers and nodes in different vlans cannot talk to each other.
+    c1.fail("ping -c 1 -W 1 n2")
+    n1.fail("ping -c 1 -W 1 c2")
+    c2.fail("ping -c 1 -W 1 n1")
+    n2.fail("ping -c 1 -W 1 c1")
   '';
 }
