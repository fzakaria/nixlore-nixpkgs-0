From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/deviceTree: Use ufdt_apply_overlay instead of libfdt
Date: Fri, 03 Apr 2026 22:56:34 +0000
Message-ID: <506429.patch.22c4d3d433c4@nixpkgs.nixlore.dev>
In-Reply-To: <506429@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429/commits/22c4d3d433c4405afd845a204f9a67148ad27f00
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libfdt does not provide helpful error messages when failing to apply a
devicetree overlay; it simply reports:

libfdt.FdtException: pylibfdt error -1: FDT_ERR_NOTFOUND

ufdt_apply_overlay instead provides a bit more helpful message:

ERROR: ufdt_overlay_do_fixups():Couldn't find 'foo' symbol in main dtb
ERROR: ufdt_overlay_apply():failed to perform fixups in overlay

Instead of using pylibfdt's fdt_overlay_apply, shell out to
ufdt_apply_overlay. This is a little less ideal than FFI used today, but
apply_overlays is not performance sensitive and we get much more helpful
output when things go wrong.
---
 .../linux/device-tree/apply_overlays.py       | 44 ++++++-------------
 .../os-specific/linux/device-tree/default.nix |  2 +
 2 files changed, 16 insertions(+), 30 deletions(-)

diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
index 8b9f6f33dc3e..6af296e5693e 100644
--- a/pkgs/os-specific/linux/device-tree/apply_overlays.py
+++ b/pkgs/os-specific/linux/device-tree/apply_overlays.py
@@ -4,8 +4,10 @@ from functools import cached_property
 import json
 from pathlib import Path
 import shutil
+import subprocess
+import os
 
-from libfdt import Fdt, FdtException, FDT_ERR_NOSPACE, FDT_ERR_NOTFOUND, fdt_overlay_apply
+from libfdt import Fdt, FdtException, FDT_ERR_NOTFOUND
 
 
 @dataclass
@@ -35,39 +37,27 @@ def get_compatible(fdt) -> set[str]:
         else:
             raise e
 
+def apply_overlay(base: Path, dtbo: Path):
+    temp = base.with_suffix(".tmp")
+    subprocess.check_call(["ufdt_apply_overlay", base, dtbo, temp])
+    os.replace(temp, base)
 
-def apply_overlay(dt: Fdt, dto: Fdt) -> Fdt:
-    while True:
-        # we need to copy the buffers because they can be left in an inconsistent state
-        # if the operation fails (ref: fdtoverlay source)
-        result = dt.as_bytearray().copy()
-        err = fdt_overlay_apply(result, dto.as_bytearray().copy())
-
-        if err == 0:
-            new_dt = Fdt(result)
-            # trim the extra space from the final tree
-            new_dt.pack()
-            return new_dt
-
-        if err == -FDT_ERR_NOSPACE:
-            # not enough space, add some blank space and try again
-            # magic number of more space taken from fdtoverlay
-            dt.resize(dt.totalsize() + 65536)
-            continue
-
-        raise FdtException(err)
 
 def process_dtb(rel_path: Path, source: Path, destination: Path, overlays_data: list[Overlay]):
     source_dt = source / rel_path
+    dest_path = destination / rel_path
+    dest_path.parent.mkdir(parents=True, exist_ok=True)
+    shutil.copy(source / rel_path, dest_path)
+
     print(f"Processing source device tree {rel_path}...")
-    with source_dt.open("rb") as fd:
-        dt = Fdt(fd.read())
 
     for overlay in overlays_data:
         if overlay.filter and overlay.filter not in str(rel_path):
             print(f"  Skipping overlay {overlay.name}: filter does not match")
             continue
 
+        with dest_path.open("rb") as fd:
+            dt = Fdt(fd.read())
         dt_compatible = get_compatible(dt)
         if len(dt_compatible) == 0:
             print(f"  Device tree {rel_path} has no compatible string set. Assuming it's compatible with overlay")
@@ -76,13 +66,7 @@ def process_dtb(rel_path: Path, source: Path, destination: Path, overlays_data:
             continue
 
         print(f"  Applying overlay {overlay.name}")
-        dt = apply_overlay(dt, overlay.fdt)
-
-    print(f"Saving final device tree {rel_path}...")
-    dest_path = destination / rel_path
-    dest_path.parent.mkdir(parents=True, exist_ok=True)
-    with dest_path.open("wb") as fd:
-        fd.write(dt.as_bytearray())
+        apply_overlay(dest_path, overlay.dtbo_file)
 
 def main():
     parser = ArgumentParser(description='Apply a list of overlays to a directory of device trees')
diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index a40c2d7c355b..6b9cd3018faf 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -5,6 +5,7 @@
   dtc,
   writers,
   python3,
+  ufdt,
 }:
 
 {
@@ -40,6 +41,7 @@
       name = "device-tree-overlays";
       nativeBuildInputs = [
         (python3.pythonOnBuildForHost.withPackages (ps: [ ps.libfdt ]))
+        ufdt
       ];
       buildCommand = ''
         python ${./apply_overlays.py} --source ${base} --destination $out --overlays ${writers.writeJSON "overlays.json" overlays'}
