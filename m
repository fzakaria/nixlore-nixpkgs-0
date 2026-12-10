From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] nixos/qemu-vm: move acelerator checks to python codebase
Date: Thu, 10 Dec 2026 02:44:18 +0000
Message-ID: <600131.patch.a259dc8089d6@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/a259dc8089d6f3f36d96ca6d49768a7be3fe26df
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Step one of several to port the remainder of the Bash script into the
new Python codebase we have for starting QEMU machines.
---
 nixos/modules/virtualisation/qemu-vm.nix      | 31 +---------
 .../run-virtiofsd-qemu/package.nix            |  8 ++-
 .../run_virtiofsd_qemu/__init__.py            | 58 +++++++++++++++++--
 3 files changed, 60 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 56c4b013d2de..f8bf51cc29a4 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -300,41 +300,12 @@ let
       (builtins.concatStringsSep "")
     ]}
 
-    ${lib.optionalString cfg.qemu.forceAccel (
-      if hostPkgs.stdenv.hostPlatform.isLinux then
-        ''
-          # Check for hardware-accelerated virtualisation support (KVM)
-          if [ ! -e /dev/kvm ]; then
-            echo "forceAccel is enabled but /dev/kvm does not exist." >&2
-            echo "Hardware-accelerated virtualisation (KVM) is not available on this system." >&2
-            exit 1
-          elif [ ! -r /dev/kvm ] || [ ! -w /dev/kvm ]; then
-            echo "forceAccel is enabled but /dev/kvm is not accessible (permission denied)." >&2
-            echo "Check that the nix build user is in the 'kvm' group or that /dev/kvm has the correct permissions." >&2
-            exit 1
-          fi
-        ''
-      else if hostPkgs.stdenv.hostPlatform.isDarwin then
-        ''
-          # Check for hardware-accelerated virtualisation support (HVF)
-          if ! sysctl -n kern.hv_support 2>/dev/null | grep -q 1; then
-            echo "forceAccel is enabled but Hypervisor.framework is not available on this system." >&2
-            exit 1
-          fi
-        ''
-      else
-        ''
-          echo "forceAccel is enabled but no known accelerator is available for this platform." >&2
-          exit 1
-        ''
-    )}
-
     ${lib.optionalString needsVirtiofs ''
       export NIX_VIRTIOFS_DIR=$(mktemp -d)
     ''}
 
     # Start QEMU.
-    exec ${lib.getExe runScript} \
+    exec ${lib.getExe runScript} ${lib.optionalString cfg.qemu.forceAccel "--force-accel"} \
       ${lib.optionalString needsVirtiofs ''
         --virtiofs-paths ${
           lib.concatStringsSep " " (
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
index 4865ee34f71c..ebc6f0eee2b4 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
@@ -7,6 +7,7 @@
   setuptools,
   ty,
   makeBinaryWrapper,
+  darwin,
 }:
 
 buildPythonApplication {
@@ -39,7 +40,12 @@ buildPythonApplication {
 
   postInstall = ''
     wrapProgram $out/bin/run-virtiofsd-qemu \
-      --prefix PATH : "${lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ])}"
+      --prefix PATH : "${
+        lib.makeBinPath (
+          lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ]
+          ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.system_cmds ]
+        )
+      }"
   '';
 
   meta = {
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index a25a9e0cd6e9..1b3b117162ac 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -1,7 +1,9 @@
 import argparse
 import asyncio
 import logging
+import os
 import signal
+import subprocess
 from contextlib import AsyncExitStack, asynccontextmanager
 from os import environ
 from pathlib import Path
@@ -54,7 +56,43 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
             await proc.communicate()
 
 
-def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
+async def assert_accelerator_available():
+    if platform == "linux":
+        devkvm = Path("/dev/kvm")
+        if not devkvm.exists():
+            logger.error("forceAccel is enabled but /dev/kvm does not exist.")
+            fatal_error(
+                "Hardware-accelerated virtualisation (KVM) is not available on this system."
+            )
+
+        if not (os.access(devkvm, os.W_OK) and os.access(devkvm, os.R_OK)):
+            logger.error(
+                "forceAccel is enabled but /dev/kvm is not accessible (permission denied)."
+            )
+            fatal_error(
+                "Check that the nix build user is in the 'kvm' group or that /dev/kvm has the correct permissions."
+            )
+    elif platform == "darwin":
+        proc = await asyncio.create_subprocess_exec(
+            "sysctl",
+            "-n",
+            "kern.hv_support",
+            stdout=subprocess.PIPE,
+            stderr=subprocess.DEVNULL,
+        )
+        stdout, _ = await proc.communicate()
+        if proc.returncode == 0 and stdout.decode("utf-8").strip() == "1":
+            return
+        fatal_error(
+            "forceAccel is enabled but Hypervisor.framework is not available on this system."
+        )
+    else:
+        fatal_error(
+            "forceAccel is enabled but no known accelerator is available for this platform."
+        )
+
+
+def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str], bool]:
     parser = argparse.ArgumentParser()
     parser.add_argument(
         "--virtiofs-paths",
@@ -62,6 +100,11 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
         default=[],
         help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
     )
+    parser.add_argument(
+        "--force-accel",
+        action="store_true",
+        help="Whether it's intended to run with an accelerator.",
+    )
 
     args, qemu_args = parser.parse_known_args()
     if not qemu_args:
@@ -79,19 +122,22 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
 
     defs = []
     for defin in args.virtiofs_paths:
-        args = defin.split(":")
-        if len(args) != 4:
+        inner = defin.split(":")
+        if len(inner) != 4:
             fatal_error(
                 f"--virtiofs-paths definition '{defin}' doesn't have four params separated by ':'!"
             )
-        defs.append((args[0], Path(args[1]), args[2], args[3]))
+        defs.append((inner[0], Path(inner[1]), inner[2], inner[3]))
 
-    return defs, qemu_args
+    return defs, qemu_args, args.force_accel
 
 
 async def amain():
     logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
-    args, qemu_args = extract_arguments()
+    args, qemu_args, force_accel = extract_arguments()
+
+    if force_accel:
+        await assert_accelerator_available()
 
     if args:
         if platform != "linux":
