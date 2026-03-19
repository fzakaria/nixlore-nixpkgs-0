From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/82] nixos/test-driver: required vm_names and container_names
Date: Thu, 19 Mar 2026 06:10:36 +0000
Message-ID: <501226.patch.8c8bf9b0903d@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/8c8bf9b0903de9725b6505163fbfd116cb2ad639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/__init__.py    | 18 ++++++++----------
 .../lib/test-driver/src/test_driver/driver.py  | 10 ++++------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 733e92d894ec..0f42f2842c77 100755
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -178,20 +178,18 @@ def main() -> None:
     if args.debug_hook_attach is not None:
         debugger = Debug(logger, args.debug_hook_attach)
 
-    if args.vm_names is not None and args.vm_start_scripts is not None:
-        assert len(args.vm_names) == len(args.vm_start_scripts), (
-            f"the number of vm names and vm start scripts must be the same: {args.vm_names} vs. {args.vm_start_scripts}"
-        )
-    if args.container_names is not None and args.container_start_scripts is not None:
-        assert len(args.container_names) == len(args.container_start_scripts), (
-            f"the number of container names and container start scripts must be the same: {args.container_names} vs. {args.container_start_scripts}"
-        )
+    assert len(args.vm_names) == len(args.vm_start_scripts), (
+        f"the number of vm names and vm start scripts must be the same: {args.vm_names} vs. {args.vm_start_scripts}"
+    )
+    assert len(args.container_names) == len(args.container_start_scripts), (
+        f"the number of container names and container start scripts must be the same: {args.container_names} vs. {args.container_start_scripts}"
+    )
 
     with Driver(
         vm_names=args.vm_names,
-        vm_start_scripts=args.vm_start_scripts or [],
+        vm_start_scripts=args.vm_start_scripts,
         container_names=args.container_names,
-        container_start_scripts=args.container_start_scripts or [],
+        container_start_scripts=args.container_start_scripts,
         vlans=args.vlans,
         tests=args.testscript.read_text(),
         out_dir=output_directory,
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 6b01828d270c..15103ec6e234 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -79,9 +79,9 @@ class Driver:
 
     def __init__(
         self,
-        vm_names: list[str] | None,
+        vm_names: list[str],
         vm_start_scripts: list[str],
-        container_names: list[str] | None,
+        container_names: list[str],
         container_start_scripts: list[str],
         vlans: list[int],
         tests: str,
@@ -116,9 +116,7 @@ class Driver:
                 out_dir=self.out_dir,
                 logger=self.logger,
             )
-            for name, vm_start_script in zip(
-                vm_names or (len(vm_start_scripts) * [None]), vm_start_scripts
-            )
+            for name, vm_start_script in zip(vm_names, vm_start_scripts)
         ]
 
         if len(container_start_scripts) > 0:
@@ -135,7 +133,7 @@ class Driver:
                 out_dir=self.out_dir,
             )
             for name, container_start_script in zip(
-                container_names or (len(container_start_scripts) * [None]),
+                container_names,
                 container_start_scripts,
             )
         ]
