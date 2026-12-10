From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] run-virtiofsd-qemu: create typed settings structure
Date: Thu, 10 Dec 2026 02:44:19 +0000
Message-ID: <600131.patch.d6a9b0a6eeb4@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/d6a9b0a6eeb4b3d3a285e9006a546f2851ae1102
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got a tuple from argparse which then turned into a triple with
preprocessed settings for virtiofsd and more to come. This is an
increasingly weird structure, turn it into a dataclass instead.
---
 .../run_virtiofsd_qemu/__init__.py            | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 1b3b117162ac..e707864d5321 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -5,6 +5,7 @@ import os
 import signal
 import subprocess
 from contextlib import AsyncExitStack, asynccontextmanager
+from dataclasses import dataclass
 from os import environ
 from pathlib import Path
 from sys import exit, platform
@@ -92,7 +93,14 @@ async def assert_accelerator_available():
         )
 
 
-def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str], bool]:
+@dataclass
+class Settings:
+    virtiofsds: list[tuple[str, Path, str, str]]
+    qemu_args: list[str]
+    force_accel: bool
+
+
+def extract_arguments() -> Settings:
     parser = argparse.ArgumentParser()
     parser.add_argument(
         "--virtiofs-paths",
@@ -129,17 +137,21 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str], bo
             )
         defs.append((inner[0], Path(inner[1]), inner[2], inner[3]))
 
-    return defs, qemu_args, args.force_accel
+    return Settings(
+        virtiofsds=defs,
+        qemu_args=qemu_args,
+        force_accel=args.force_accel,
+    )
 
 
 async def amain():
     logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
-    args, qemu_args, force_accel = extract_arguments()
+    settings = extract_arguments()
 
-    if force_accel:
+    if settings.force_accel:
         await assert_accelerator_available()
 
-    if args:
+    if settings.virtiofsds:
         if platform != "linux":
             fatal_error(
                 "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
@@ -154,11 +166,13 @@ async def amain():
         await asyncio.gather(
             *(
                 virtiofsds.enter_async_context(virtiofsd(virtiofs_dir, *defin))
-                for defin in args
+                for defin in settings.virtiofsds
             )
         )
 
-        proc = await asyncio.create_subprocess_exec(*qemu_args, close_fds=False)
+        proc = await asyncio.create_subprocess_exec(
+            *settings.qemu_args, close_fds=False
+        )
         loop = asyncio.get_running_loop()
         loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
         loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
