From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deviceTree.applyOverlays: Copy through other files
Date: Sun, 20 Jul 2025 02:40:36 +0000
Message-ID: <426809.patch.73c79c63e376@nixpkgs.nixlore.dev>
In-Reply-To: <426809@nixpkgs.nixlore.dev>
References: <426809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426809/commits/73c79c63e3769e9501b3d1d3787b8b902718c6c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source devicetree package can have overlays (dtbo) files. When
applying overlays specified with hardware.deviceTree.overlays, the dtbos
from the source are dropped. Make applyOverlays copy through all non-DTB
files. This matches the behavior when there are no
hardware.deviceTree.overlays described for the system.

(cherry picked from commit b09db1f090fb614b7531abad2a8804a87f4872b7)
---
 .../linux/device-tree/apply_overlays.py       | 65 +++++++++++--------
 1 file changed, 38 insertions(+), 27 deletions(-)

diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
index 1fd0ba16cdf9..035433adc512 100644
--- a/pkgs/os-specific/linux/device-tree/apply_overlays.py
+++ b/pkgs/os-specific/linux/device-tree/apply_overlays.py
@@ -3,6 +3,7 @@ from dataclasses import dataclass
 from functools import cached_property
 import json
 from pathlib import Path
+import shutil
 
 from libfdt import Fdt, FdtException, FDT_ERR_NOSPACE, FDT_ERR_NOTFOUND, fdt_overlay_apply
 
@@ -56,6 +57,33 @@ def apply_overlay(dt: Fdt, dto: Fdt) -> Fdt:
 
         raise FdtException(err)
 
+def process_dtb(rel_path: Path, source: Path, destination: Path, overlays_data: list[Overlay]):
+    source_dt = source / rel_path
+    print(f"Processing source device tree {rel_path}...")
+    with source_dt.open("rb") as fd:
+        dt = Fdt(fd.read())
+
+    for overlay in overlays_data:
+        if overlay.filter and overlay.filter not in str(rel_path):
+            print(f"  Skipping overlay {overlay.name}: filter does not match")
+            continue
+
+        dt_compatible = get_compatible(dt)
+        if len(dt_compatible) == 0:
+            print(f"  Device tree {rel_path} has no compatible string set. Assuming it's compatible with overlay")
+        elif not overlay.compatible.intersection(dt_compatible):
+            print(f"  Skipping overlay {overlay.name}: {overlay.compatible} is incompatible with {dt_compatible}")
+            continue
+
+        print(f"  Applying overlay {overlay.name}")
+        dt = apply_overlay(dt, overlay.fdt)
+
+    print(f"Saving final device tree {rel_path}...")
+    dest_path = destination / rel_path
+    dest_path.parent.mkdir(parents=True, exist_ok=True)
+    with dest_path.open("wb") as fd:
+        fd.write(dt.as_bytearray())
+
 def main():
     parser = ArgumentParser(description='Apply a list of overlays to a directory of device trees')
     parser.add_argument("--source", type=Path, help="Source directory")
@@ -77,33 +105,16 @@ def main():
             for item in json.load(fd)
         ]
 
-    for source_dt in source.glob("**/*.dtb"):
-        rel_path = source_dt.relative_to(source)
-
-        print(f"Processing source device tree {rel_path}...")
-        with source_dt.open("rb") as fd:
-            dt = Fdt(fd.read())
-
-        for overlay in overlays_data:
-            if overlay.filter and overlay.filter not in str(rel_path):
-                print(f"  Skipping overlay {overlay.name}: filter does not match")
-                continue
-
-            dt_compatible = get_compatible(dt)
-            if len(dt_compatible) == 0:
-                print(f"  Device tree {rel_path} has no compatible string set. Assuming it's compatible with overlay")
-            elif not overlay.compatible.intersection(dt_compatible):
-                print(f"  Skipping overlay {overlay.name}: {overlay.compatible} is incompatible with {dt_compatible}")
-                continue
-
-            print(f"  Applying overlay {overlay.name}")
-            dt = apply_overlay(dt, overlay.fdt)
-
-        print(f"Saving final device tree {rel_path}...")
-        dest_path = destination / rel_path
-        dest_path.parent.mkdir(parents=True, exist_ok=True)
-        with dest_path.open("wb") as fd:
-            fd.write(dt.as_bytearray())
+    for dirpath, dirnames, filenames in source.walk():
+        for filename in filenames:
+            rel_path = (dirpath / filename).relative_to(source)
+            if filename.endswith(".dtb"):
+                process_dtb(rel_path, source, destination, overlays_data)
+            else:
+                # Copy other files through
+                dest_path = destination / rel_path
+                dest_path.parent.mkdir(parents=True, exist_ok=True)
+                shutil.copy(source / rel_path, dest_path)
 
 
 if __name__ == '__main__':
