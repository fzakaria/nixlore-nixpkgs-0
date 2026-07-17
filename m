From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos/test-driver: view nspawn X11 interactively
Date: Fri, 17 Jul 2026 22:48:53 +0000
Message-ID: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/8a8d00e90ea68b2fb5abed87509b2bb13120b55d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Connect TigerVNC to x11vnc through the existing shared directory,
and stop the viewer and server with the container.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../test-driver/src/test_driver/__init__.py   |   1 +
 .../lib/test-driver/src/test_driver/driver.py |   5 +
 .../src/test_driver/machine/__init__.py       |  20 ++
 .../src/test_driver/machine/nspawn_display.py | 201 ++++++++++++++++++
 nixos/lib/testing/driver-configuration.nix    |  60 ++++--
 nixos/lib/testing/interactive.nix             |   6 +
 6 files changed, 274 insertions(+), 19 deletions(-)
 create mode 100644 nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 568ac5758d05..a63e881bbca3 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -178,6 +178,7 @@ def main() -> None:
         logger=logger,
         keep_machine_state=args.keep_machine_state,
         debug=debugger,
+        interactive=bool(args.interactive),
     ) as driver:
         if driver.config.enable_ssh_backdoor:
             driver.dump_machine_ssh()
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index a3891313b817..e40dae73c100 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -30,6 +30,7 @@ from test_driver.machine import (
     QemuMachine,
     retry,
 )
+from test_driver.machine.nspawn_display import NspawnVncConfiguration
 from test_driver.polling_condition import PollingCondition
 from test_driver.vlan import VLan
 
@@ -37,6 +38,7 @@ from test_driver.vlan import VLan
 class NodeConfiguration(BaseModel):
     name: str
     start_script: Path
+    vnc: NspawnVncConfiguration | None = None
 
 
 class DriverConfiguration(BaseModel):
@@ -158,6 +160,7 @@ class Driver:
         logger: AbstractLogger,
         keep_machine_state: bool = False,
         debug: DebugAbstract = DebugNop(),
+        interactive: bool = False,
     ):
         self.config = config
         self.tests = config.test_script.read_text()
@@ -166,6 +169,7 @@ class Driver:
         self.debug = debug
         self.polling_conditions = []
         self.keep_machine_state = keep_machine_state
+        self.interactive = interactive
 
     def __enter__(self) -> "Driver":
         self.race_timer = threading.Timer(
@@ -214,6 +218,7 @@ class Driver:
             NspawnMachine(
                 name=name,
                 start_command=container_config.start_script.as_posix(),
+                vnc=container_config.vnc if self.interactive else None,
                 tmp_dir=tmp_dir,
                 logger=self.logger,
                 keep_machine_state=self.keep_machine_state,
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 79d9e3cd459c..7708deb4207c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -32,6 +32,7 @@ from test_driver.duration import (
 from test_driver.efi import EfiVariable, EfiVars
 from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
+from test_driver.machine.nspawn_display import NspawnVnc, NspawnVncConfiguration
 from test_driver.machine.ocr import (
     perform_ocr_on_screenshot,
     perform_ocr_variants_on_screenshot,
@@ -1687,6 +1688,7 @@ class NspawnMachine(BaseMachine):
     machine_sock_path: Path
     machine_sock: socket.socket | None
     notify_thread: threading.Thread | None
+    vnc: NspawnVnc | None
 
     @staticmethod
     def machine_name_from_start_command(start_command: str) -> str:
@@ -1703,6 +1705,7 @@ class NspawnMachine(BaseMachine):
         logger: AbstractLogger,
         callbacks: list[Callable] | None = None,
         keep_machine_state: bool = False,
+        vnc: NspawnVncConfiguration | None = None,
     ):
         # TODO: don't compute `name` from `start_command` path, instead thread it down explicitly.
         # See analogous TODO in `QemuStartCommand::machine_name`.
@@ -1716,6 +1719,8 @@ class NspawnMachine(BaseMachine):
         )
 
         self.start_command = start_command
+        self.vnc_configuration = vnc
+        self.vnc = None
         self.process = None
         self.notify_thread = None
         # State maintained by the notify-socket drainer thread (see
@@ -1806,6 +1811,8 @@ class NspawnMachine(BaseMachine):
         return f'ssh -o User=root -o ProxyCommand="{proxy_cmd}" bash'
 
     def release(self) -> None:
+        self._stop_vnc()
+
         if self.process is None:
             return
 
@@ -2053,6 +2060,18 @@ class NspawnMachine(BaseMachine):
         journal_thread = threading.Thread(target=self._stream_journal, daemon=True)
         journal_thread.start()
 
+        if self.vnc_configuration is not None:
+            if any(name in os.environ for name in ("DISPLAY", "WAYLAND_DISPLAY")):
+                self.vnc = NspawnVnc(self, self.vnc_configuration)
+                self.vnc.start()
+            else:
+                self.log("no graphical host display available; VNC viewer disabled")
+
+    def _stop_vnc(self) -> None:
+        if self.vnc is not None:
+            self.vnc.stop()
+            self.vnc = None
+
     def shutdown(self) -> None:
         """
         Shut down the container, waiting for it to exit.
@@ -2075,6 +2094,7 @@ class NspawnMachine(BaseMachine):
                 timeout=timeout.total_seconds() if timeout is not None else None
             )
             self.process = None
+            self._stop_vnc()
 
 
 class MachineDeprecationWrapper:
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
new file mode 100644
index 000000000000..d751eaf0cbfa
--- /dev/null
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -0,0 +1,201 @@
+import datetime as dt
+import shlex
+import socket
+import subprocess
+import tempfile
+import threading
+from pathlib import Path
+from typing import TYPE_CHECKING, Self
+
+from pydantic import BaseModel
+
+if TYPE_CHECKING:
+    from test_driver.machine import NspawnMachine
+
+
+class NspawnVncConfiguration(BaseModel):
+    x11vnc: Path
+    tigervnc: Path
+
+
+def _container_running(machine: "NspawnMachine") -> bool:
+    process = machine.process
+    return process is not None and process.poll() is None
+
+
+class VncServer:
+    unit = "nixos-test-vnc"
+
+    def __init__(
+        self,
+        machine: "NspawnMachine",
+        x11vnc_executable: Path,
+        socket_path: Path,
+        stop_event: threading.Event,
+    ) -> None:
+        self.machine = machine
+        self.x11vnc_executable = x11vnc_executable
+        self.socket_path = socket_path
+        self.stop_event = stop_event
+
+    def _command(self) -> list[str]:
+        container_socket = Path("/tmp/shared") / self.socket_path.relative_to(
+            self.machine.shared_dir
+        )
+        return [
+            str(self.x11vnc_executable),
+            "-display",
+            ":0",
+            "-auth",
+            "/root/.Xauthority",
+            "-unixsock",
+            str(container_socket),
+            "-desktop",
+            f"{self.machine.name} (nspawn)",
+            # Suppress the password warning for our private Unix socket.
+            "-nopw",
+            # Disable IPv4 and IPv6 TCP listeners; use only the Unix socket.
+            "-rfbport",
+            "0",
+            "-rfbportv6",
+            "0",
+        ]
+
+    def __enter__(self) -> Self:
+        command = shlex.join(
+            [
+                "systemd-run",
+                "--quiet",
+                "--collect",
+                "--service-type=exec",
+                f"--unit={self.unit}",
+                *self._command(),
+            ]
+        )
+        try:
+            self.machine.succeed(command, timeout=dt.timedelta(seconds=5))
+        except BaseException:
+            self._stop()
+            raise
+        return self
+
+    def wait_ready(self) -> bool:
+        while not self.stop_event.is_set() and _container_running(self.machine):
+            with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
+                connection.settimeout(1)
+                try:
+                    connection.connect(str(self.socket_path))
+                    return True
+                except (FileNotFoundError, ConnectionRefusedError, TimeoutError):
+                    pass
+
+            status, _ = self.machine.execute(
+                f"systemctl is-active --quiet {self.unit}.service",
+                timeout=dt.timedelta(seconds=5),
+            )
+            if status != 0:
+                raise RuntimeError("VNC server exited before accepting connections")
+            self.stop_event.wait(0.5)
+        return False
+
+    def _stop(self) -> None:
+        if _container_running(self.machine):
+            try:
+                self.machine.execute(
+                    f"systemctl stop {self.unit}.service",
+                    timeout=dt.timedelta(seconds=5),
+                )
+            except Exception as error:
+                self.machine.log(f"failed to stop the VNC server: {error}")
+
+    def __exit__(self, *_: object) -> None:
+        self._stop()
+
+
+class VncViewer:
+    def __init__(
+        self,
+        machine: "NspawnMachine",
+        tigervnc_executable: Path,
+        socket_path: Path,
+        stop_event: threading.Event,
+    ) -> None:
+        self.machine = machine
+        self.tigervnc_executable = tigervnc_executable
+        self.socket_path = socket_path
+        self.stop_event = stop_event
+
+    def __enter__(self) -> Self:
+        self.process = subprocess.Popen(
+            [str(self.tigervnc_executable), str(self.socket_path)],
+            # Keep terminal Ctrl-C from reaching the viewer; driver cleanup stops it.
+            start_new_session=True,
+        )
+        self.machine.log(f"VNC viewer running (pid {self.process.pid})")
+        return self
+
+    def wait(self) -> None:
+        while not self.stop_event.is_set() and _container_running(self.machine):
+            if self.process.poll() is not None:
+                self.machine.log(
+                    f"VNC viewer exited (status {self.process.returncode})"
+                )
+                return
+            self.stop_event.wait(0.5)
+
+    def __exit__(self, *_: object) -> None:
+        self.process.terminate()
+        try:
+            self.process.wait(timeout=5)
+        except subprocess.TimeoutExpired:
+            self.process.kill()
+            self.process.wait()
+
+
+class NspawnVnc:
+    """Show a container's default X11 display in TigerVNC."""
+
+    def __init__(
+        self, machine: "NspawnMachine", configuration: NspawnVncConfiguration
+    ) -> None:
+        self.machine = machine
+        self.configuration = configuration
+        self.stop_event = threading.Event()
+        self.thread = threading.Thread(target=self._run, daemon=True)
+
+    def start(self) -> None:
+        self.thread.start()
+
+    def stop(self) -> None:
+        self.stop_event.set()
+        self.thread.join(timeout=15)
+        if self.thread.is_alive():
+            self.machine.log("VNC worker did not stop within 15 seconds")
+
+    def _run(self) -> None:
+        try:
+            self.machine.wait_for_x()
+            if self.stop_event.is_set():
+                return
+
+            with tempfile.TemporaryDirectory(dir=self.machine.shared_dir) as directory:
+                host_socket = Path(directory) / "vnc.sock"
+                with VncServer(
+                    self.machine,
+                    self.configuration.x11vnc,
+                    host_socket,
+                    self.stop_event,
+                ) as server:
+                    if not server.wait_ready() or self.stop_event.is_set():
+                        return
+
+                    with VncViewer(
+                        self.machine,
+                        self.configuration.tigervnc,
+                        host_socket,
+                        self.stop_event,
+                    ) as viewer:
+                        viewer.wait()
+        except Exception as error:
+            if not self.stop_event.is_set():
+                self.machine.log(f"failed to open the VNC viewer: {error}")
diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
index 222332d51fad..2f30ec0e95db 100644
--- a/nixos/lib/testing/driver-configuration.nix
+++ b/nixos/lib/testing/driver-configuration.nix
@@ -7,23 +7,26 @@
 let
   inherit (lib) types;
 
-  nodeConfigurationAttrs = lib.mkOption {
-    internal = true;
-    type = types.attrsOf (
-      types.submodule {
-        options = {
-          name = lib.mkOption {
-            internal = true;
-            type = types.str;
-          };
-          start_script = lib.mkOption {
-            internal = true;
-            type = types.path;
-          };
-        };
-      }
-    );
-  };
+  nodeConfigurationAttrs =
+    extraOptions:
+    lib.mkOption {
+      internal = true;
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            name = lib.mkOption {
+              internal = true;
+              type = types.str;
+            };
+            start_script = lib.mkOption {
+              internal = true;
+              type = types.path;
+            };
+          }
+          // extraOptions;
+        }
+      );
+    };
 in
 {
   options = {
@@ -32,8 +35,27 @@ in
       internal = true;
       type = types.submodule {
         options = {
-          vms = nodeConfigurationAttrs;
-          containers = nodeConfigurationAttrs;
+          vms = nodeConfigurationAttrs { };
+          containers = nodeConfigurationAttrs {
+            vnc = lib.mkOption {
+              internal = true;
+              default = null;
+              type = types.nullOr (
+                types.submodule {
+                  options = {
+                    x11vnc = lib.mkOption {
+                      internal = true;
+                      type = types.path;
+                    };
+                    tigervnc = lib.mkOption {
+                      internal = true;
+                      type = types.path;
+                    };
+                  };
+                }
+              );
+            };
+          };
           vlans = lib.mkOption {
             internal = true;
             type = types.listOf types.ints.unsigned;
diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
index 4088cc2abfc1..49958010c7c4 100644
--- a/nixos/lib/testing/interactive.nix
+++ b/nixos/lib/testing/interactive.nix
@@ -46,6 +46,12 @@ in
   config = {
     interactive.qemu.package = hostPkgs.qemu;
     interactive.extraDriverArgs = [ "--interactive" ];
+    interactive.driverConfiguration.containers = lib.mapAttrs (_: machine: {
+      vnc = lib.mkIf machine.services.xserver.enable {
+        x11vnc = lib.getExe hostPkgs.x11vnc;
+        tigervnc = lib.getExe' hostPkgs.tigervnc "vncviewer";
+      };
+    }) config.containers;
     passthru.driverInteractive = config.interactive.driver;
   };
 }
