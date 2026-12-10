From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] run-virtiofsd-qemu: rename to run-qemu
Date: Thu, 10 Dec 2026 02:44:21 +0000
Message-ID: <600131.patch.c697cc3a7dc8@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/c697cc3a7dc8548d25fcb36fb11a79a8978010bd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to take over the responsibilities from the
virtualisation.qemu start-script entirely.
---
 ci/OWNERS                                     |   2 +-
 nixos/modules/virtualisation/qemu-vm.nix      |   2 +-
 .../virtualisation/run-qemu/default.nix       |   5 +
 .../virtualisation/run-qemu/package.nix       |  57 +++++
 .../virtualisation/run-qemu/pyproject.toml    |  13 +
 .../run-qemu/run_qemu/__init__.py             | 223 ++++++++++++++++++
 .../modules/virtualisation/run-qemu/shell.nix |   4 +
 .../run-virtiofsd-qemu/default.nix            |   5 -
 .../run-virtiofsd-qemu/package.nix            |  57 -----
 .../run-virtiofsd-qemu/pyproject.toml         |  13 -
 .../run_virtiofsd_qemu/__init__.py            | 223 ------------------
 .../run-virtiofsd-qemu/shell.nix              |   4 -
 12 files changed, 304 insertions(+), 304 deletions(-)
 create mode 100644 nixos/modules/virtualisation/run-qemu/default.nix
 create mode 100644 nixos/modules/virtualisation/run-qemu/package.nix
 create mode 100644 nixos/modules/virtualisation/run-qemu/pyproject.toml
 create mode 100644 nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
 create mode 100644 nixos/modules/virtualisation/run-qemu/shell.nix
 delete mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
 delete mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
 delete mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
 delete mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
 delete mode 100644 nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 40c2bc6bfd45..4f605c14f5f6 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -532,7 +532,7 @@ pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @4evy @johnrtitor
 /nixos/lib/testing                                          @NixOS/test-driver
 /nixos/tests/nixos-test-driver                              @NixOS/test-driver
 /nixos/modules/virtualisation/nspawn-container/run-nspawn   @NixOS/test-driver
-/nixos/modules/virtualisation/run-virtiofsd-qemu            @NixOS/test-driver
+/nixos/modules/virtualisation/run-qemu                      @NixOS/test-driver
 
 # Boot security
 /pkgs/by-name/au/autopen    @NixOS/boot-security
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3227122d162d..a4490c8d01a9 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -29,7 +29,7 @@ let
 
   consoles = lib.concatMapStringsSep " " (c: "console=${c}") cfg.qemu.consoles;
 
-  runScript = hostPkgs.callPackage ./run-virtiofsd-qemu {
+  runScript = hostPkgs.callPackage ./run-qemu {
     inherit qemu;
   };
 
diff --git a/nixos/modules/virtualisation/run-qemu/default.nix b/nixos/modules/virtualisation/run-qemu/default.nix
new file mode 100644
index 000000000000..7faf2b7d6bb1
--- /dev/null
+++ b/nixos/modules/virtualisation/run-qemu/default.nix
@@ -0,0 +1,5 @@
+{ python3Packages, qemu }:
+
+python3Packages.callPackage ./package.nix {
+  inherit qemu;
+}
diff --git a/nixos/modules/virtualisation/run-qemu/package.nix b/nixos/modules/virtualisation/run-qemu/package.nix
new file mode 100644
index 000000000000..a2fd7471a167
--- /dev/null
+++ b/nixos/modules/virtualisation/run-qemu/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  buildPythonApplication,
+  virtiofsd,
+  ruff,
+  setuptools,
+  ty,
+  makeBinaryWrapper,
+  darwin,
+  qemu,
+}:
+
+buildPythonApplication {
+  pname = "run-qemu";
+  version = "1.0";
+  pyproject = true;
+
+  src = ./.;
+
+  build-system = [
+    setuptools
+  ];
+
+  doCheck = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeCheckInputs = [
+    ruff
+    ty
+  ];
+
+  checkPhase = ''
+    echo -e "\x1b[32m## run ty\x1b[0m"
+    ty check --error-on-warning run_qemu
+    echo -e "\x1b[32m## run ruff check\x1b[0m"
+    ruff check .
+    echo -e "\x1b[32m## run ruff format\x1b[0m"
+    ruff format --check --diff .
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/run-qemu \
+      --prefix PATH : "${
+        lib.makeBinPath (
+          [ qemu ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ]
+          ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.system_cmds ]
+        )
+      }"
+  '';
+
+  meta = {
+    mainProgram = "run-qemu";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/nixos/modules/virtualisation/run-qemu/pyproject.toml b/nixos/modules/virtualisation/run-qemu/pyproject.toml
new file mode 100644
index 000000000000..69d6e5c6dff5
--- /dev/null
+++ b/nixos/modules/virtualisation/run-qemu/pyproject.toml
@@ -0,0 +1,13 @@
+[build-system]
+requires = ["setuptools"]
+build-backend = "setuptools.build_meta"
+
+[project]
+name = "run-qemu"
+version = "1.0"
+
+[project.scripts]
+run-qemu = "run_qemu:main"
+
+[tool.setuptools.packages]
+find = {}
diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
new file mode 100644
index 000000000000..abe2db032e3e
--- /dev/null
+++ b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
@@ -0,0 +1,223 @@
+import argparse
+import asyncio
+import logging
+import os
+import signal
+import subprocess
+from contextlib import AsyncExitStack, asynccontextmanager
+from dataclasses import dataclass
+from os import environ
+from pathlib import Path
+from sys import exit, platform
+
+logger = logging.getLogger(__name__)
+
+
+def fatal_error(msg: str):
+    logger.error(msg)
+    exit(1)
+
+
+async def create_empty_disk_image(target: Path, size: int):
+    loop = asyncio.get_running_loop()
+    if not await loop.run_in_executor(None, lambda: target.exists()):
+        cmd = [
+            "qemu-img",
+            "create",
+            "-f",
+            "qcow2",
+            target,
+            f"{size}M",
+        ]
+
+        proc = await asyncio.create_subprocess_exec(*cmd)
+        returncode = await proc.wait()
+        if returncode != 0:
+            raise subprocess.CalledProcessError(returncode=returncode, cmd=cmd)
+
+
+@asynccontextmanager
+async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
+    socket_path = virtiofs_dir / tag
+    proc = await asyncio.create_subprocess_exec(
+        "virtiofsd",
+        f"--socket-path={socket_path}",
+        f"--shared-dir={source.resolve()}",
+        *([] if flag == "readwrite" else [f"--{flag}"]),
+        "--sandbox=none",
+        "--seccomp=none",
+        f"--cache={cache}",
+        "--no-announce-submounts",
+        "--translate-uid=host:65534:0:1",
+        "--translate-gid=host:65534:0:1",
+    )
+
+    try:
+        loop = asyncio.get_running_loop()
+        while not await loop.run_in_executor(None, lambda: socket_path.exists()):
+            if proc.returncode is not None:
+                fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
+            await asyncio.sleep(1)
+
+        yield
+    finally:
+        try:
+            proc.terminate()
+            async with asyncio.timeout(2):
+                await proc.communicate()
+        except ProcessLookupError:
+            pass
+        except TimeoutError:
+            logger.warning(
+                f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
+            )
+            proc.kill()
+            await proc.communicate()
+
+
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
+@dataclass
+class Settings:
+    virtiofsds: list[tuple[str, Path, str, str]]
+    qemu_args: list[str]
+    force_accel: bool
+    empty_disk_images: list[int]
+
+
+def extract_arguments() -> Settings:
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "--virtiofs-paths",
+        nargs="+",
+        default=[],
+        help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
+    )
+    parser.add_argument(
+        "--force-accel",
+        action="store_true",
+        help="Whether it's intended to run with an accelerator.",
+    )
+    parser.add_argument(
+        "--empty-disk-images",
+        nargs="+",
+        type=int,
+        default=[],
+        help="Empty disk images to create. Each value is the size in MiB.",
+    )
+
+    args, qemu_args = parser.parse_known_args()
+    if not qemu_args:
+        logger.warning("No command to run specified, exiting")
+        exit(0)
+
+    if qemu_args[0] != "--":
+        fatal_error(
+            "Usage error: expected command to run separated with '--' from the args passed to this program!"
+        )
+    qemu_args.pop(0)
+    if not qemu_args:
+        logger.warning("No command to run specified, exiting")
+        exit(0)
+
+    defs = []
+    for defin in args.virtiofs_paths:
+        inner = defin.split(":")
+        if len(inner) != 4:
+            fatal_error(
+                f"--virtiofs-paths definition '{defin}' doesn't have four params separated by ':'!"
+            )
+        defs.append((inner[0], Path(inner[1]), inner[2], inner[3]))
+
+    return Settings(
+        virtiofsds=defs,
+        qemu_args=qemu_args,
+        force_accel=args.force_accel,
+        empty_disk_images=args.empty_disk_images,
+    )
+
+
+async def amain():
+    logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
+    settings = extract_arguments()
+
+    if settings.force_accel:
+        await assert_accelerator_available()
+
+    if settings.virtiofsds:
+        if platform != "linux":
+            fatal_error(
+                "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
+            )
+
+        try:
+            virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
+        except KeyError:
+            fatal_error("NIX_VIRTIOFS_DIR is unset!")
+
+    await asyncio.gather(
+        *(
+            create_empty_disk_image(Path(f"empty{idx}.qcow2"), size)
+            for idx, size in enumerate(settings.empty_disk_images)
+        )
+    )
+
+    async with AsyncExitStack() as virtiofsds:
+        await asyncio.gather(
+            *(
+                virtiofsds.enter_async_context(virtiofsd(virtiofs_dir, *defin))
+                for defin in settings.virtiofsds
+            )
+        )
+
+        proc = await asyncio.create_subprocess_exec(
+            *settings.qemu_args, close_fds=False
+        )
+        loop = asyncio.get_running_loop()
+        loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
+        loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
+        await proc.communicate()
+
+    return proc.returncode
+
+
+def main():
+    return asyncio.run(amain())
+
+
+if __name__ == "__main__":
+    exit(main())
diff --git a/nixos/modules/virtualisation/run-qemu/shell.nix b/nixos/modules/virtualisation/run-qemu/shell.nix
new file mode 100644
index 000000000000..2befa77d0f5a
--- /dev/null
+++ b/nixos/modules/virtualisation/run-qemu/shell.nix
@@ -0,0 +1,4 @@
+{
+  pkgs ? import ../../../.. { },
+}:
+pkgs.callPackage ./default.nix { }
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
deleted file mode 100644
index 7faf2b7d6bb1..000000000000
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ python3Packages, qemu }:
-
-python3Packages.callPackage ./package.nix {
-  inherit qemu;
-}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
deleted file mode 100644
index c461df0894f6..000000000000
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonApplication,
-  virtiofsd,
-  ruff,
-  setuptools,
-  ty,
-  makeBinaryWrapper,
-  darwin,
-  qemu,
-}:
-
-buildPythonApplication {
-  pname = "run-virtiofsd-qemu";
-  version = "1.0";
-  pyproject = true;
-
-  src = ./.;
-
-  build-system = [
-    setuptools
-  ];
-
-  doCheck = true;
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-  nativeCheckInputs = [
-    ruff
-    ty
-  ];
-
-  checkPhase = ''
-    echo -e "\x1b[32m## run ty\x1b[0m"
-    ty check --error-on-warning run_virtiofsd_qemu
-    echo -e "\x1b[32m## run ruff check\x1b[0m"
-    ruff check .
-    echo -e "\x1b[32m## run ruff format\x1b[0m"
-    ruff format --check --diff .
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/run-virtiofsd-qemu \
-      --prefix PATH : "${
-        lib.makeBinPath (
-          [ qemu ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ]
-          ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.system_cmds ]
-        )
-      }"
-  '';
-
-  meta = {
-    mainProgram = "run-virtiofsd-qemu";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml b/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
deleted file mode 100644
index cec74d22667c..000000000000
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/pyproject.toml
+++ /dev/null
@@ -1,13 +0,0 @@
-[build-system]
-requires = ["setuptools"]
-build-backend = "setuptools.build_meta"
-
-[project]
-name = "run-virtiofsd-qemu"
-version = "1.0"
-
-[project.scripts]
-run-virtiofsd-qemu = "run_virtiofsd_qemu:main"
-
-[tool.setuptools.packages]
-find = {}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
deleted file mode 100644
index abe2db032e3e..000000000000
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ /dev/null
@@ -1,223 +0,0 @@
-import argparse
-import asyncio
-import logging
-import os
-import signal
-import subprocess
-from contextlib import AsyncExitStack, asynccontextmanager
-from dataclasses import dataclass
-from os import environ
-from pathlib import Path
-from sys import exit, platform
-
-logger = logging.getLogger(__name__)
-
-
-def fatal_error(msg: str):
-    logger.error(msg)
-    exit(1)
-
-
-async def create_empty_disk_image(target: Path, size: int):
-    loop = asyncio.get_running_loop()
-    if not await loop.run_in_executor(None, lambda: target.exists()):
-        cmd = [
-            "qemu-img",
-            "create",
-            "-f",
-            "qcow2",
-            target,
-            f"{size}M",
-        ]
-
-        proc = await asyncio.create_subprocess_exec(*cmd)
-        returncode = await proc.wait()
-        if returncode != 0:
-            raise subprocess.CalledProcessError(returncode=returncode, cmd=cmd)
-
-
-@asynccontextmanager
-async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
-    socket_path = virtiofs_dir / tag
-    proc = await asyncio.create_subprocess_exec(
-        "virtiofsd",
-        f"--socket-path={socket_path}",
-        f"--shared-dir={source.resolve()}",
-        *([] if flag == "readwrite" else [f"--{flag}"]),
-        "--sandbox=none",
-        "--seccomp=none",
-        f"--cache={cache}",
-        "--no-announce-submounts",
-        "--translate-uid=host:65534:0:1",
-        "--translate-gid=host:65534:0:1",
-    )
-
-    try:
-        loop = asyncio.get_running_loop()
-        while not await loop.run_in_executor(None, lambda: socket_path.exists()):
-            if proc.returncode is not None:
-                fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
-            await asyncio.sleep(1)
-
-        yield
-    finally:
-        try:
-            proc.terminate()
-            async with asyncio.timeout(2):
-                await proc.communicate()
-        except ProcessLookupError:
-            pass
-        except TimeoutError:
-            logger.warning(
-                f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
-            )
-            proc.kill()
-            await proc.communicate()
-
-
-async def assert_accelerator_available():
-    if platform == "linux":
-        devkvm = Path("/dev/kvm")
-        if not devkvm.exists():
-            logger.error("forceAccel is enabled but /dev/kvm does not exist.")
-            fatal_error(
-                "Hardware-accelerated virtualisation (KVM) is not available on this system."
-            )
-
-        if not (os.access(devkvm, os.W_OK) and os.access(devkvm, os.R_OK)):
-            logger.error(
-                "forceAccel is enabled but /dev/kvm is not accessible (permission denied)."
-            )
-            fatal_error(
-                "Check that the nix build user is in the 'kvm' group or that /dev/kvm has the correct permissions."
-            )
-    elif platform == "darwin":
-        proc = await asyncio.create_subprocess_exec(
-            "sysctl",
-            "-n",
-            "kern.hv_support",
-            stdout=subprocess.PIPE,
-            stderr=subprocess.DEVNULL,
-        )
-        stdout, _ = await proc.communicate()
-        if proc.returncode == 0 and stdout.decode("utf-8").strip() == "1":
-            return
-        fatal_error(
-            "forceAccel is enabled but Hypervisor.framework is not available on this system."
-        )
-    else:
-        fatal_error(
-            "forceAccel is enabled but no known accelerator is available for this platform."
-        )
-
-
-@dataclass
-class Settings:
-    virtiofsds: list[tuple[str, Path, str, str]]
-    qemu_args: list[str]
-    force_accel: bool
-    empty_disk_images: list[int]
-
-
-def extract_arguments() -> Settings:
-    parser = argparse.ArgumentParser()
-    parser.add_argument(
-        "--virtiofs-paths",
-        nargs="+",
-        default=[],
-        help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
-    )
-    parser.add_argument(
-        "--force-accel",
-        action="store_true",
-        help="Whether it's intended to run with an accelerator.",
-    )
-    parser.add_argument(
-        "--empty-disk-images",
-        nargs="+",
-        type=int,
-        default=[],
-        help="Empty disk images to create. Each value is the size in MiB.",
-    )
-
-    args, qemu_args = parser.parse_known_args()
-    if not qemu_args:
-        logger.warning("No command to run specified, exiting")
-        exit(0)
-
-    if qemu_args[0] != "--":
-        fatal_error(
-            "Usage error: expected command to run separated with '--' from the args passed to this program!"
-        )
-    qemu_args.pop(0)
-    if not qemu_args:
-        logger.warning("No command to run specified, exiting")
-        exit(0)
-
-    defs = []
-    for defin in args.virtiofs_paths:
-        inner = defin.split(":")
-        if len(inner) != 4:
-            fatal_error(
-                f"--virtiofs-paths definition '{defin}' doesn't have four params separated by ':'!"
-            )
-        defs.append((inner[0], Path(inner[1]), inner[2], inner[3]))
-
-    return Settings(
-        virtiofsds=defs,
-        qemu_args=qemu_args,
-        force_accel=args.force_accel,
-        empty_disk_images=args.empty_disk_images,
-    )
-
-
-async def amain():
-    logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
-    settings = extract_arguments()
-
-    if settings.force_accel:
-        await assert_accelerator_available()
-
-    if settings.virtiofsds:
-        if platform != "linux":
-            fatal_error(
-                "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
-            )
-
-        try:
-            virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
-        except KeyError:
-            fatal_error("NIX_VIRTIOFS_DIR is unset!")
-
-    await asyncio.gather(
-        *(
-            create_empty_disk_image(Path(f"empty{idx}.qcow2"), size)
-            for idx, size in enumerate(settings.empty_disk_images)
-        )
-    )
-
-    async with AsyncExitStack() as virtiofsds:
-        await asyncio.gather(
-            *(
-                virtiofsds.enter_async_context(virtiofsd(virtiofs_dir, *defin))
-                for defin in settings.virtiofsds
-            )
-        )
-
-        proc = await asyncio.create_subprocess_exec(
-            *settings.qemu_args, close_fds=False
-        )
-        loop = asyncio.get_running_loop()
-        loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
-        loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
-        await proc.communicate()
-
-    return proc.returncode
-
-
-def main():
-    return asyncio.run(amain())
-
-
-if __name__ == "__main__":
-    exit(main())
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix
deleted file mode 100644
index 2befa77d0f5a..000000000000
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/shell.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  pkgs ? import ../../../.. { },
-}:
-pkgs.callPackage ./default.nix { }
