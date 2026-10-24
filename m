From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/qemu-vm: fix startup issues, port virtiofs job-control to Python
Date: Sat, 24 Oct 2026 22:07:34 +0000
Message-ID: <578536.patch.0d3c8369631a@nixpkgs.nixlore.dev>
In-Reply-To: <578536@nixpkgs.nixlore.dev>
References: <578536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578536/commits/0d3c8369631a66ea6b3361a40fc37871f39dc3dd
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue we were chasing was an number of QEMU VMs being started up in
large tests[1], introduced by the migration from 9pfs to virtiofs[2]. What
happened here was

* When having a large number of VMs (and at least 3x the amount of
  virtiofsd procs), some processes aren't ready for operation leading
  QEMU to fail because the sockets it exposes aren't ready yet.

* The tests hang indefinitely now since the process is dead, but the
  stdout fd is still open as it's used by the virtiofsd processes.

* As a result, the startup logic for a VM in the test-driver assumes the
  VM to be dead and tries to fully read its stdout which hangs since it's
  still used by the virtiofsd procs.

I tried to fix this in pure Bash, but decided to give up since Bash's
job control logic is a hot mess. Also, a naive implementation would
notably slow down the startup of tests since we need a loop for
virtiofsd having set up all sockets before starting QEMU and with
asyncio we can wait on all of them rather than doing all of this
sequentially.

The virtiofsd configuration is passed to the Python script via CLI args
on purpose to still evaluate Bash variables that are sadly part of the
interface.

I think it'd make sense to move more of the start script into this
Python package, but my main goal is to have something ready where we can
be confident that the original bug got fixed. This refactoring can be
done iteratively in follow-ups.

[1] e.g. https://hydra.nixos.org/build/350180953/step/3/log/tail
[2] https://github.com/NixOS/nixpkgs/pull/552774
---
 nixos/modules/virtualisation/qemu-vm.nix      |  47 ++++---
 .../run-virtiofsd-qemu/default.nix            |   3 +
 .../run-virtiofsd-qemu/package.nix            |  49 +++++++
 .../run-virtiofsd-qemu/pyproject.toml         |  13 ++
 .../run_virtiofsd_qemu/__init__.py            | 120 ++++++++++++++++++
 .../run-virtiofsd-qemu/shell.nix              |   4 +
 6 files changed, 211 insertions(+), 25 deletions(-)
 create mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
 create mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
 create mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
 create mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
 create mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 40f9db9b7107..3a5914f5a6c7 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -28,6 +28,8 @@ let
 
   consoles = lib.concatMapStringsSep " " (c: "console=${c}") cfg.qemu.consoles;
 
+  runScript = hostPkgs.callPackage ./run-virtiofsd-qemu { };
+
   driveOptions =
     { ... }:
     {
@@ -326,33 +328,28 @@ let
         ''
     )}
 
-    ${lib.optionalString useVirtiofs ''
-      echo "Starting virtiofs daemons..."
-      NIX_VIRTIOFS_DIR=$(mktemp -d)
-      ${lib.concatLines (
-        lib.mapAttrsToList (tag: share: ''
-          ${lib.getExe hostPkgs.virtiofsd} \
-            --socket-path="$NIX_VIRTIOFS_DIR"/"${tag}" \
-            --shared-dir="$(readlink -f "${share.source}")" \
-            ${if share.writable then "--writeback" else "--readonly"} \
-            --sandbox=none \
-            --seccomp=none \
-            --cache=${share.cache} \
-            --no-announce-submounts \
-            --translate-uid=host:65534:0:1 \
-            --translate-gid=host:65534:0:1 \
-            &
-        '') cfg.sharedDirectories
-      )}
-    ''}
+    export NIX_VIRTIOFS_DIR=$(mktemp -d)
 
     # Start QEMU.
-    exec ${
-      qemu-common.qemuBinaryWith {
-        qemuPkg = qemu;
-        forceAccel = cfg.qemu.forceAccel;
-      }
-    } \
+    exec ${lib.getExe runScript} \
+      ${
+        lib.optionalString (useVirtiofs && cfg.sharedDirectories != { })
+          "--virtiofs-paths ${
+            lib.concatStringsSep " " (
+              lib.mapAttrsToList (
+                tag: share:
+                "${tag}:${share.source}:${share.cache}:${if share.writable then "writeback" else "readonly"}"
+              ) cfg.sharedDirectories
+            )
+          }"
+      } \
+      -- \
+      ${
+        qemu-common.qemuBinaryWith {
+          qemuPkg = qemu;
+          forceAccel = cfg.qemu.forceAccel;
+        }
+      } \
         -name ${config.system.name} \
         -m ${toString config.virtualisation.memorySize} \
         -smp ${toString config.virtualisation.cores} \
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
new file mode 100644
index 000000000000..eb843221e7a7
--- /dev/null
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.callPackage ./package.nix { }
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
new file mode 100644
index 000000000000..1353cca38f5f
--- /dev/null
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonApplication,
+  virtiofsd,
+  ruff,
+  setuptools,
+  ty,
+}:
+
+buildPythonApplication {
+  pname = "run-virtiofsd-qemu";
+  version = "1.0";
+  pyproject = true;
+
+  src = ./.;
+
+  postPatch = ''
+    substituteInPlace ./run_virtiofsd_qemu/__init__.py \
+      --replace-fail "@virtiofsd@" "${lib.getExe virtiofsd}"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    virtiofsd
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    ruff
+    ty
+  ];
+
+  checkPhase = ''
+    echo -e "\x1b[32m## run ty\x1b[0m"
+    ty check --error-on-warning run_virtiofsd_qemu
+    echo -e "\x1b[32m## run ruff check\x1b[0m"
+    ruff check .
+    echo -e "\x1b[32m## run ruff format\x1b[0m"
+    ruff format --check --diff .
+  '';
+
+  meta = {
+    mainProgram = "run-virtiofsd-qemu";
+  };
+}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml b/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
new file mode 100644
index 000000000000..cec74d22667c
--- /dev/null
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
@@ -0,0 +1,13 @@
+[build-system]
+requires = ["setuptools"]
+build-backend = "setuptools.build_meta"
+
+[project]
+name = "run-virtiofsd-qemu"
+version = "1.0"
+
+[project.scripts]
+run-virtiofsd-qemu = "run_virtiofsd_qemu:main"
+
+[tool.setuptools.packages]
+find = {}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
new file mode 100644
index 000000000000..56726f41391d
--- /dev/null
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -0,0 +1,120 @@
+import argparse
+import asyncio
+import logging
+import signal
+import subprocess
+from contextlib import AsyncExitStack, asynccontextmanager
+from os import environ
+from pathlib import Path
+from sys import exit
+
+logger = logging.getLogger(__name__)
+
+
+def fatal_error(msg: str):
+    logger.error(msg)
+    exit(1)
+
+
+@asynccontextmanager
+async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
+    socket_path = virtiofs_dir / tag
+    proc = await asyncio.create_subprocess_exec(
+        "@virtiofsd@",
+        f"--socket-path={socket_path}",
+        f"--shared-dir={source.resolve()}",
+        f"--{flag}",
+        "--sandbox=none",
+        "--seccomp=none",
+        f"--cache={cache}",
+        "--no-announce-submounts",
+        "--translate-uid=host:65534:0:1",
+        "--translate-gid=host:65534:0:1",
+    )
+
+    loop = asyncio.get_running_loop()
+    while not await loop.run_in_executor(None, lambda: socket_path.exists()):
+        if proc.returncode is not None:
+            fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
+        await asyncio.sleep(1)
+
+    yield
+
+    try:
+        proc.terminate()
+        async with asyncio.timeout(2):
+            await proc.communicate()
+    except ProcessLookupError:
+        pass
+    except subprocess.TimeoutExpired:
+        logger.warning(
+            f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
+        )
+        proc.kill()
+        await proc.communicate()
+
+
+def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "--virtiofs-paths",
+        nargs="+",
+        help="Paths to be exposed with virtiofsd in the format 'tag:source:mode:cache'",
+    )
+
+    args, qemu_args = parser.parse_known_args()
+    if not qemu_args:
+        logger.warning("No command to run specified, exiting")
+        exit(0)
+
+    if qemu_args[0] != "--":
+        fatal_error(
+            "Usage error: expected command to run separated with '--' from the args pased to this program!"
+        )
+    qemu_args.pop(0)
+    if not qemu_args:
+        logger.warning("No command to run specified, exiting")
+        exit(0)
+
+    defs = []
+    for defin in args.virtiofs_paths:
+        args = defin.split(":")
+        if len(args) != 4:
+            fatal_error(
+                f"--virtio-paths definition '{defin}' doesn't have four params separated by ':'!"
+            )
+        defs.append((args[0], Path(args[1]), args[2], args[3]))
+
+    return defs, qemu_args
+
+
+async def amain():
+    logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
+    args, qemu_args = extract_arguments()
+
+    try:
+        virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
+    except KeyError:
+        fatal_error("NIX_VIRTIOFS_DIR is unset!")
+
+    async with AsyncExitStack() as virtiofsds:
+        await asyncio.gather(
+            *(
+                virtiofsds.enter_async_context(virtiofsd(virtiofs_dir, *defin))
+                for defin in args
+            )
+        )
+
+        proc = await asyncio.create_subprocess_exec(*qemu_args)
+        loop = asyncio.get_running_loop()
+        loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
+        loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
+        await proc.communicate()
+
+
+def main():
+    asyncio.run(amain())
+
+
+if __name__ == "__main__":
+    asyncio.run(main())
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix
new file mode 100644
index 000000000000..2befa77d0f5a
--- /dev/null
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix
@@ -0,0 +1,4 @@
+{
+  pkgs ? import ../../../.. { },
+}:
+pkgs.callPackage ./default.nix { }
