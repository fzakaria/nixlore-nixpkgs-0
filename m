From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: atomically update copied destination files
Date: Sun, 21 Sep 2025 13:16:48 +0000
Message-ID: <444960.patch.94c190a55c1f@nixpkgs.nixlore.dev>
In-Reply-To: <444960@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960/commits/94c190a55c1f00548be5e490e0d9f5410ddd209c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We absolutely do not want to leave an incomplete file behind in /boot
since an incomplete initrd would render the machine unbootable. Errors
while writing are relatively common, mostly due to full /boot
partitions.

systemd-boot-builder does never attempt to re-write already existing
files which means that such situations are not fixable by re-running
nixos-rebuild etc. Instead the user needs to know about internals of the
systemd-boot and manually delete the correct file to recover from a
partially written kernel or (more commonly) initrd in /boot.

Note that this used to be a non issue since systemd-boot-builder used to
always delete all kernels and initrds before copying kernels and
initrds, so dest.exist() would always return False. This was fixed in
f2ca99055823b3c2ce762ea2d4a315086a530c3d, revealing the underlying bad
assumption (that copyfile() always succeeds or fails without writing
anything).

The solution is to write to a temporary file first and move it to the
destination path only after this has succeeded. This way, if an error
occurs during copying, only a file distinct from dest is left behind
which would be cleaned up by subsequent runs of remove_old_entries().

Resolves #444066.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index e1f2b2a32a6c..0a22375f1109 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -8,6 +8,7 @@ import re
 import shutil
 import subprocess
 import sys
+import tempfile
 import warnings
 import json
 from typing import NamedTuple, Any, Sequence
@@ -64,7 +65,9 @@ class SystemIdentifier(NamedTuple):
 
 def copy_if_not_exists(source: Path, dest: Path) -> None:
     if not dest.exists():
-        shutil.copyfile(source, dest)
+        _hdl, tmpfile = tempfile.mkstemp(dir=dest.parent, prefix=dest.name)
+        shutil.copyfile(source, tmpfile)
+        shutil.move(tmpfile, dest)
 
 
 def generation_dir(profile: str | None, generation: int) -> Path:
