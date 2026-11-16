From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: pass /dev/fd arguments through to QEMU
Date: Mon, 16 Nov 2026 04:11:27 +0000
Message-ID: <588883.patch.0415612a9db8@nixpkgs.nixlore.dev>
In-Reply-To: <588883@nixpkgs.nixlore.dev>
References: <588883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588883/commits/0415612a9db841a0905ac6e3eee6b301bad8fb2b
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SMBIOS credentials are passed to QEMU as a Bash process substitution
(-smbios type=11,path=<(...)). Since 0d3c836 the start script launches
QEMU through run-virtiofsd-qemu, whose asyncio.create_subprocess_exec()
closes all inherited file descriptors, so QEMU fails with "Could not
open '/dev/fd/63'" and every x86 VM using virtualisation.credentials
with the default smbios mechanism fails to start. Keep the open file
descriptors referenced as /dev/fd/N in QEMU's arguments with pass_fds.

Fixes nixosTests.systemd-initrd-credentials, nixosTests.spire and
nixosTests.systemd-journal-upload.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../run_virtiofsd_qemu/__init__.py            | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 74177acbd5a4..b08f4a918c33 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -1,6 +1,8 @@
 import argparse
 import asyncio
 import logging
+import os
+import re
 import signal
 from contextlib import AsyncExitStack, asynccontextmanager
 from os import environ
@@ -54,6 +56,20 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
             await proc.communicate()
 
 
+def referenced_fds(args: list[str]) -> list[int]:
+    """Open file descriptors referenced as /dev/fd/N, e.g. from Bash process substitution."""
+    fds = []
+    for fd in sorted(
+        {int(n) for arg in args for n in re.findall(r"/dev/fd/(\d+)", arg)}
+    ):
+        try:
+            os.fstat(fd)
+        except OSError:
+            continue
+        fds.append(fd)
+    return fds
+
+
 def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
     parser = argparse.ArgumentParser()
     parser.add_argument(
@@ -105,7 +121,9 @@ async def amain():
             )
         )
 
-        proc = await asyncio.create_subprocess_exec(*qemu_args)
+        proc = await asyncio.create_subprocess_exec(
+            *qemu_args, pass_fds=referenced_fds(qemu_args)
+        )
         loop = asyncio.get_running_loop()
         loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
         loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
