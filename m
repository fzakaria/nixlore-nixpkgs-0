From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: prevent VNC workers from restarting containers
Date: Sun, 25 Oct 2026 00:58:00 +0000
Message-ID: <578580.patch.26a179675f77@nixpkgs.nixlore.dev>
In-Reply-To: <578580@nixpkgs.nixlore.dev>
References: <578580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578580/commits/26a179675f77d4aa2c69a2992d750bd583969bbb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A VNC worker can sometimes restart a container that has just stopped.
This happens because it calls machine.wait_for_x(), which uses
machine.execute(). execute() starts the machine if it is not running.

Split out NspawnProcess to represent a single running instance of an
NspawnMachine container. NspawnMachine's execute() is allowed to create
a new NspawnProcess if the container is not running, but NspawnProcess
cannot start a new container.

Switch the VNC viewer from NspawnMachine to NspawnProcess. This ensures
that execute() calls made by the VNC viewer cannot restart a stopped
container.

Assisted-by: Codex, GPT-6-Astra high
---
 .../src/test_driver/machine/__init__.py       | 169 ++-----------
 .../src/test_driver/machine/nspawn.py         | 225 ++++++++++++++++++
 .../src/test_driver/machine/nspawn_display.py |  60 +++--
 nixos/tests/all-tests.nix                     |   1 +
 .../nixos-test-driver/nspawn-interactive.nix  |  60 ++++-
 nixos/tests/nixos-test-driver/nspawn-x11.nix  |  24 ++
 6 files changed, 359 insertions(+), 180 deletions(-)
 create mode 100644 nixos/lib/test-driver/src/test_driver/machine/nspawn.py
 create mode 100644 nixos/tests/nixos-test-driver/nspawn-x11.nix

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 96dfabcca6e7..9e8d09f53a21 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -18,7 +18,6 @@ import warnings
 from abc import ABC, abstractmethod
 from collections.abc import Callable, Generator
 from contextlib import _GeneratorContextManager, contextmanager, nullcontext
-from functools import cached_property
 from pathlib import Path
 from queue import Queue
 from typing import Any
@@ -32,6 +31,7 @@ from test_driver.duration import (
 from test_driver.efi import EfiVariable, EfiVars
 from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
+from test_driver.machine.nspawn import NspawnProcess
 from test_driver.machine.nspawn_display import NspawnVnc, NspawnVncConfiguration
 from test_driver.machine.ocr import (
     perform_ocr_on_screenshot,
@@ -1685,8 +1685,7 @@ class NspawnMachine(BaseMachine):
     pid: int | None
 
     machine_sock_path: Path
-    machine_sock: socket.socket | None
-    notify_thread: threading.Thread | None
+    container: NspawnProcess | None
     vnc: NspawnVnc | None
 
     @staticmethod
@@ -1721,12 +1720,7 @@ class NspawnMachine(BaseMachine):
         self.vnc_configuration = vnc
         self.vnc = None
         self.process = None
-        self.notify_thread = None
-        # State maintained by the notify-socket drainer thread (see
-        # `_drain_notify_socket`). Guarded by `_notify_lock`.
-        self._notify_lock = threading.Lock()
-        self._notify_ready = False
-        self._notify_leader_pid: int | None = None
+        self.container = None
 
         self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
 
@@ -1735,13 +1729,13 @@ class NspawnMachine(BaseMachine):
         Wait until it is possible to connect to the X server.
         """
         _warn_if_numeric_duration(timeout, "wait_for_x")
+        timeout = as_timedelta(timeout)
 
-        def check_x(_last_try: bool) -> bool:
-            status, _ = self.execute("xwininfo -root >/dev/null 2>&1")
-            return status == 0
+        self.start()
+        assert self.container is not None
 
-        with self.nested("waiting for the X11 server"):
-            retry(check_x, as_timedelta(timeout))
+        # Keep checking the driver's polling conditions during public waits.
+        self.container.wait_for_x(timeout, before_probe=self.run_callbacks)
 
     def send_key(
         self,
@@ -1815,9 +1809,6 @@ class NspawnMachine(BaseMachine):
         if self.process is None:
             return
 
-        if self.machine_sock:
-            self.machine_sock.close()
-
         self.logger.info(f"kill NspawnMachine (pid {self.process.pid})")
         self.process.terminate()
         # Wait for the wrapper to finish its context-manager cleanups
@@ -1831,91 +1822,19 @@ class NspawnMachine(BaseMachine):
             )
             self.process.kill()
             self.process.wait()
+        assert self.container is not None
+        self.container.close()
+        self.container = None
         self.process = None
 
     def is_up(self) -> bool:
         return self.process is not None
 
-    def _drain_notify_socket(self) -> None:
-        """Continuously drain the container's `sd_notify` socket (NOTIFY_SOCKET)
-        for the whole lifetime of the container, recording readiness and the
-        leader PID as they arrive.
-
-        Draining must not stop after boot: the container's PID 1 re-sends
-        `READY=1` on every `systemctl daemon-reexec` (the same Manager.Reexecute
-        that switch-to-configuration issues on a systemd change). If nothing
-        reads the socket, its receive buffer fills and PID 1 blocks in
-        `sendmsg()` to NOTIFY_SOCKET while re-executing -- it never finishes
-        re-initializing, and every later `systemctl` call inside the container
-        hangs or fails with `Transport endpoint is not connected`.
-        """
-        assert self.machine_sock is not None
-        sock = self.machine_sock
-        proc = self.process
-        assert proc is not None
-        # Bound the thread to the container's lifetime: on
-        # `wait_for_shutdown()` only non-None `proc.poll()` ends the loop.
-        # On exit of PID 1, any datagrams still queued are stale, so drop them.
-        while proc.poll() is None:
-            try:
-                # Block (with a timeout so we notice the container exiting)
-                # rather than busy-poll; we just need to keep the buffer empty.
-                sock.settimeout(0.5)
-                data, _ = sock.recvfrom(4096)
-            except (TimeoutError, BlockingIOError):
-                continue
-            except OSError:
-                break
-            ready = False
-            leader_pid = None
-            for line in data.decode(errors="replace").splitlines():
-                if line == "READY=1":
-                    ready = True
-                if line.startswith("X_NSPAWN_LEADER_PID="):
-                    leader_pid = int(line.split("=")[1])
-            if ready or leader_pid is not None:
-                with self._notify_lock:
-                    if ready:
-                        self._notify_ready = True
-                    if leader_pid is not None:
-                        self._notify_leader_pid = leader_pid
-
-    @cached_property
+    @property
     def get_systemd_process(self) -> int:
-        """Block until startup is complete and return the PID of the container's systemd process.
-
-        Readiness and the leader PID are reported over NOTIFY_SOCKET, which is
-        drained by `_drain_notify_socket` (started in `start()`); we just wait
-        for that thread to record both.
-        """
-        assert self.process is not None
-
-        start_time = time.monotonic()
-        last_warning = start_time
-        delay = 0.01
-        max_delay = 0.5
-
-        # Poll the socket until we have the container leader PID
-        while True:
-            if self.process.poll() is not None:
-                raise MachineError("systemd-nspawn process exited unexpectedly")
-
-            with self._notify_lock:
-                is_ready = self._notify_ready
-                container_pid = self._notify_leader_pid
-            if is_ready and container_pid is not None:
-                return container_pid
-
-            # Print periodic warnings every 10s so the user knows we aren't deadlocked
-            now = time.monotonic()
-            if now - last_warning > 10.0:
-                self.log(
-                    f"still waiting for container '{self.name}' to reach ready state..."
-                )
-                last_warning = now
-
-            time.sleep(delay)
-            delay = min(delay * 2, max_delay)
+        """Wait for startup and return the container's systemd PID."""
+        assert self.container is not None
+        return self.container.wait_for_boot()
 
     def _execute(
         self,
@@ -1925,44 +1844,8 @@ class NspawnMachine(BaseMachine):
         timeout: dt.timedelta | None = dt.timedelta(minutes=15),
     ) -> tuple[int, str]:
         self.start()
-
-        container_pid = self.get_systemd_process
-        nsenter = shutil.which("nsenter")
-        assert nsenter is not None
-
-        # Sourcing /etc/profile on every call of `_execute` ensures a correct shell
-        # environment (correct PATH, etc.). This is slower than the QEMU version.
-        #
-        # NOTE If the test calls switch-to-configuration (with a differently configured specialization)
-        # this will use the /etc/profile of the new specialisation while `QemuMachine` nodes
-        # will continue to use the original /etc/profile.
-        command = (
-            "set -eo pipefail; "
-            "export USER=root HOME=/root DISPLAY=:0.0; "
-            f"source /etc/profile; set -u; {command}"
-        )
-
-        cp = subprocess.run(
-            [
-                nsenter,
-                "--target",
-                str(container_pid),
-                "--mount",
-                "--uts",
-                "--ipc",
-                "--net",
-                "--pid",
-                "--cgroup",
-                "/bin/sh",
-                "-c",
-                command,
-            ],
-            env={},
-            timeout=timeout.total_seconds() if timeout is not None else None,
-            stdout=subprocess.PIPE,
-            text=True,
-        )
-        return (cp.returncode, cp.stdout)
+        assert self.container is not None
+        return self.container.execute(command, timeout)
 
     def _stream_journal(self) -> None:
         assert self.process is not None, "Container not started"
@@ -2032,8 +1915,8 @@ class NspawnMachine(BaseMachine):
         if self.machine_sock_path is not None and self.machine_sock_path.exists():
             self.machine_sock_path.unlink()
 
-        self.machine_sock = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_DGRAM)
-        self.machine_sock.bind(str(self.machine_sock_path))
+        notify_socket = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_DGRAM)
+        notify_socket.bind(str(self.machine_sock_path))
 
         self.process = subprocess.Popen(
             [self.start_command],
@@ -2049,19 +1932,16 @@ class NspawnMachine(BaseMachine):
 
         self.log(f"systemd-nspawn running (pid {self.process.pid})")
 
-        # Keep the notify socket drained for the container's whole lifetime, so
-        # PID 1 never blocks re-sending `READY=1` on `daemon-reexec`.
-        self.notify_thread = threading.Thread(
-            target=self._drain_notify_socket, daemon=True
+        self.container = NspawnProcess(
+            self.process, notify_socket, self.name, self.shared_dir, self.logger
         )
-        self.notify_thread.start()
 
         journal_thread = threading.Thread(target=self._stream_journal, daemon=True)
         journal_thread.start()
 
         if self.vnc_configuration is not None:
             if any(name in os.environ for name in ("DISPLAY", "WAYLAND_DISPLAY")):
-                self.vnc = NspawnVnc(self, self.vnc_configuration)
+                self.vnc = NspawnVnc(self.container, self.vnc_configuration)
                 self.vnc.start()
             else:
                 self.log("no graphical host display available; VNC viewer disabled")
@@ -2092,8 +1972,11 @@ class NspawnMachine(BaseMachine):
             self.process.wait(
                 timeout=timeout.total_seconds() if timeout is not None else None
             )
-            self.process = None
             self._stop_vnc()
+            assert self.container is not None
+            self.container.close()
+            self.container = None
+            self.process = None
 
 
 class MachineDeprecationWrapper:
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn.py
new file mode 100644
index 000000000000..3f1c3820cdd6
--- /dev/null
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn.py
@@ -0,0 +1,225 @@
+import datetime as dt
+import shutil
+import socket
+import subprocess
+import threading
+import time
+from collections.abc import Callable
+from contextlib import _GeneratorContextManager
+from pathlib import Path
+
+from test_driver.errors import MachineError, RequestedAssertionFailed
+from test_driver.logger import AbstractLogger
+
+
+class NspawnProcess:
+    """Commands and readiness for one container instance, without starting it."""
+
+    def __init__(
+        self,
+        process: subprocess.Popen,
+        notify_socket: socket.socket,
+        name: str,
+        shared_dir: Path,
+        logger: AbstractLogger,
+    ) -> None:
+        self.process = process
+        self.notify_socket = notify_socket
+        self.name = name
+        self.shared_dir = shared_dir
+        self.logger = logger
+        # State maintained by the notify-socket drainer thread (see
+        # `_drain_notify_socket`). Guarded by `_notify_lock`.
+        self._notify_lock = threading.Lock()
+        self._notify_ready = False
+        self._notify_leader_pid: int | None = None
+
+        # Keep the notify socket drained for the container's whole lifetime, so
+        # PID 1 never blocks re-sending `READY=1` on `daemon-reexec`.
+        self._notify_thread = threading.Thread(
+            target=self._drain_notify_socket, daemon=True
+        )
+        self._notify_thread.start()
+
+    def is_running(self) -> bool:
+        return self.process.poll() is None
+
+    def log(self, message: str) -> None:
+        self.logger.log(message, {"machine": self.name})
+
+    def nested(self, message: str) -> _GeneratorContextManager:
+        return self.logger.nested(message, {"machine": self.name})
+
+    def close(self) -> None:
+        self.notify_socket.close()
+        self._notify_thread.join()
+
+    def _drain_notify_socket(self) -> None:
+        """Continuously drain the container's `sd_notify` socket (NOTIFY_SOCKET)
+        for the whole lifetime of the container, recording readiness and the
+        leader PID as they arrive.
+
+        Draining must not stop after boot: the container's PID 1 re-sends
+        `READY=1` on every `systemctl daemon-reexec` (the same Manager.Reexecute
+        that switch-to-configuration issues on a systemd change). If nothing
+        reads the socket, its receive buffer fills and PID 1 blocks in
+        `sendmsg()` to NOTIFY_SOCKET while re-executing -- it never finishes
+        re-initializing, and every later `systemctl` call inside the container
+        hangs or fails with `Transport endpoint is not connected`.
+        """
+        sock = self.notify_socket
+        # Keep draining for this container's lifetime. Any datagrams still
+        # queued after it exits are stale, so drop them.
+        while self.is_running():
+            try:
+                # Block (with a timeout so we notice the container exiting)
+                # rather than busy-poll; we just need to keep the buffer empty.
+                sock.settimeout(0.5)
+                data, _ = sock.recvfrom(4096)
+            except (TimeoutError, BlockingIOError):
+                continue
+            except OSError:
+                break
+
+            ready = False
+            leader_pid = None
+            for line in data.decode(errors="replace").splitlines():
+                if line == "READY=1":
+                    ready = True
+                if line.startswith("X_NSPAWN_LEADER_PID="):
+                    leader_pid = int(line.split("=")[1])
+            if ready or leader_pid is not None:
+                with self._notify_lock:
+                    if ready:
+                        self._notify_ready = True
+                    if leader_pid is not None:
+                        self._notify_leader_pid = leader_pid
+
+    def wait_for_boot(self, stop_event: threading.Event | None = None) -> int:
+        """Block until startup is complete and return the PID of the container's systemd process.
+
+        Readiness and the leader PID are reported over NOTIFY_SOCKET, which is
+        drained by `_drain_notify_socket` (started in `__init__`); we just wait
+        for that thread to record both.
+        """
+        start_time = time.monotonic()
+        last_warning = start_time
+        delay = 0.01
+        max_delay = 0.5
+
+        # Poll the socket until we have the container leader PID
+        while True:
+            if not self.is_running():
+                raise MachineError("systemd-nspawn process exited unexpectedly")
+
+            if stop_event is not None and stop_event.is_set():
+                raise InterruptedError("container readiness wait cancelled")
+
+            with self._notify_lock:
+                is_ready = self._notify_ready
+                container_pid = self._notify_leader_pid
+            if is_ready and container_pid is not None:
+                return container_pid
+
+            # Print periodic warnings every 10s so the user knows we aren't deadlocked
+            now = time.monotonic()
+            if now - last_warning > 10.0:
+                self.log(
+                    f"still waiting for container '{self.name}' to reach ready state..."
+                )
+                last_warning = now
+
+            if stop_event is None:
+                time.sleep(delay)
+            else:
+                stop_event.wait(delay)
+            delay = min(delay * 2, max_delay)
+
+    def wait_for_x(
+        self,
+        timeout: dt.timedelta = dt.timedelta(minutes=15),
+        *,
+        stop_event: threading.Event | None = None,
+        before_probe: Callable[[], None] | None = None,
+    ) -> None:
+        """Wait until it is possible to connect to the X server."""
+        with self.nested("waiting for the X11 server"):
+            deadline = time.monotonic() + timeout.total_seconds()
+
+            while True:
+                if before_probe is not None:
+                    before_probe()
+                self.wait_for_boot(stop_event)
+
+                try:
+                    # Bound each probe so a stuck X11 connection cannot block cleanup.
+                    status, _ = self.execute(
+                        "xwininfo -root >/dev/null 2>&1",
+                        timeout=dt.timedelta(seconds=5),
+                    )
+                except subprocess.TimeoutExpired:
+                    self.log("X11 readiness check timed out")
+                else:
+                    if status == 0:
+                        return
+
+                if time.monotonic() >= deadline:
+                    raise RequestedAssertionFailed(
+                        "timed out waiting for the X11 server"
+                    )
+
+                if stop_event is None:
+                    time.sleep(1)
+                else:
+                    stop_event.wait(1)
+
+    def execute(
+        self, command: str, timeout: dt.timedelta | None = dt.timedelta(minutes=15)
+    ) -> tuple[int, str]:
+        container_pid = self.wait_for_boot()
+        nsenter = shutil.which("nsenter")
+        assert nsenter is not None
+
+        # Sourcing /etc/profile on every call of `execute` ensures a correct shell
+        # environment (correct PATH, etc.). This is slower than the QEMU version.
+        #
+        # NOTE If the test calls switch-to-configuration (with a differently configured specialization)
+        # this will use the /etc/profile of the new specialisation while `QemuMachine` nodes
+        # will continue to use the original /etc/profile.
+        command = (
+            "set -eo pipefail; "
+            "export USER=root HOME=/root DISPLAY=:0.0; "
+            f"source /etc/profile; set -u; {command}"
+        )
+
+        cp = subprocess.run(
+            [
+                nsenter,
+                "--target",
+                str(container_pid),
+                "--mount",
+                "--uts",
+                "--ipc",
+                "--net",
+                "--pid",
+                "--cgroup",
+                "/bin/sh",
+                "-c",
+                command,
+            ],
+            env={},
+            timeout=timeout.total_seconds() if timeout is not None else None,
+            stdout=subprocess.PIPE,
+            text=True,
+        )
+        return (cp.returncode, cp.stdout)
+
+    def succeed(self, command: str, timeout: dt.timedelta | None = None) -> str:
+        with self.nested(f"must succeed: {command}"):
+            (status, output) = self.execute(command, timeout=timeout)
+            if status != 0:
+                self.log(f"output: {output}")
+                raise RequestedAssertionFailed(
+                    f"command `{command}` failed (exit code {status})"
+                )
+            return output
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
index d751eaf0cbfa..221e7be0677f 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -5,12 +5,11 @@ import subprocess
 import tempfile
 import threading
 from pathlib import Path
-from typing import TYPE_CHECKING, Self
+from typing import Self
 
 from pydantic import BaseModel
 
-if TYPE_CHECKING:
-    from test_driver.machine import NspawnMachine
+from test_driver.machine.nspawn import NspawnProcess
 
 
 class NspawnVncConfiguration(BaseModel):
@@ -18,29 +17,24 @@ class NspawnVncConfiguration(BaseModel):
     tigervnc: Path
 
 
-def _container_running(machine: "NspawnMachine") -> bool:
-    process = machine.process
-    return process is not None and process.poll() is None
-
-
 class VncServer:
     unit = "nixos-test-vnc"
 
     def __init__(
         self,
-        machine: "NspawnMachine",
+        container: NspawnProcess,
         x11vnc_executable: Path,
         socket_path: Path,
         stop_event: threading.Event,
     ) -> None:
-        self.machine = machine
+        self.container = container
         self.x11vnc_executable = x11vnc_executable
         self.socket_path = socket_path
         self.stop_event = stop_event
 
     def _command(self) -> list[str]:
         container_socket = Path("/tmp/shared") / self.socket_path.relative_to(
-            self.machine.shared_dir
+            self.container.shared_dir
         )
         return [
             str(self.x11vnc_executable),
@@ -51,7 +45,7 @@ class VncServer:
             "-unixsock",
             str(container_socket),
             "-desktop",
-            f"{self.machine.name} (nspawn)",
+            f"{self.container.name} (nspawn)",
             # Suppress the password warning for our private Unix socket.
             "-nopw",
             # Disable IPv4 and IPv6 TCP listeners; use only the Unix socket.
@@ -73,14 +67,14 @@ class VncServer:
             ]
         )
         try:
-            self.machine.succeed(command, timeout=dt.timedelta(seconds=5))
+            self.container.succeed(command, timeout=dt.timedelta(seconds=5))
         except BaseException:
             self._stop()
             raise
         return self
 
     def wait_ready(self) -> bool:
-        while not self.stop_event.is_set() and _container_running(self.machine):
+        while not self.stop_event.is_set() and self.container.is_running():
             with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
                 connection.settimeout(1)
                 try:
@@ -89,7 +83,7 @@ class VncServer:
                 except (FileNotFoundError, ConnectionRefusedError, TimeoutError):
                     pass
 
-            status, _ = self.machine.execute(
+            status, _ = self.container.execute(
                 f"systemctl is-active --quiet {self.unit}.service",
                 timeout=dt.timedelta(seconds=5),
             )
@@ -99,14 +93,14 @@ class VncServer:
         return False
 
     def _stop(self) -> None:
-        if _container_running(self.machine):
+        if self.container.is_running():
             try:
-                self.machine.execute(
+                self.container.execute(
                     f"systemctl stop {self.unit}.service",
                     timeout=dt.timedelta(seconds=5),
                 )
             except Exception as error:
-                self.machine.log(f"failed to stop the VNC server: {error}")
+                self.container.log(f"failed to stop the VNC server: {error}")
 
     def __exit__(self, *_: object) -> None:
         self._stop()
@@ -115,12 +109,12 @@ class VncServer:
 class VncViewer:
     def __init__(
         self,
-        machine: "NspawnMachine",
+        container: NspawnProcess,
         tigervnc_executable: Path,
         socket_path: Path,
         stop_event: threading.Event,
     ) -> None:
-        self.machine = machine
+        self.container = container
         self.tigervnc_executable = tigervnc_executable
         self.socket_path = socket_path
         self.stop_event = stop_event
@@ -131,13 +125,13 @@ class VncViewer:
             # Keep terminal Ctrl-C from reaching the viewer; driver cleanup stops it.
             start_new_session=True,
         )
-        self.machine.log(f"VNC viewer running (pid {self.process.pid})")
+        self.container.log(f"VNC viewer running (pid {self.process.pid})")
         return self
 
     def wait(self) -> None:
-        while not self.stop_event.is_set() and _container_running(self.machine):
+        while not self.stop_event.is_set() and self.container.is_running():
             if self.process.poll() is not None:
-                self.machine.log(
+                self.container.log(
                     f"VNC viewer exited (status {self.process.returncode})"
                 )
                 return
@@ -156,9 +150,9 @@ class NspawnVnc:
     """Show a container's default X11 display in TigerVNC."""
 
     def __init__(
-        self, machine: "NspawnMachine", configuration: NspawnVncConfiguration
+        self, container: NspawnProcess, configuration: NspawnVncConfiguration
     ) -> None:
-        self.machine = machine
+        self.container = container
         self.configuration = configuration
         self.stop_event = threading.Event()
         self.thread = threading.Thread(target=self._run, daemon=True)
@@ -168,20 +162,20 @@ class NspawnVnc:
 
     def stop(self) -> None:
         self.stop_event.set()
-        self.thread.join(timeout=15)
-        if self.thread.is_alive():
-            self.machine.log("VNC worker did not stop within 15 seconds")
+        self.thread.join()
 
     def _run(self) -> None:
         try:
-            self.machine.wait_for_x()
+            self.container.wait_for_x(stop_event=self.stop_event)
             if self.stop_event.is_set():
                 return
 
-            with tempfile.TemporaryDirectory(dir=self.machine.shared_dir) as directory:
+            with tempfile.TemporaryDirectory(
+                dir=self.container.shared_dir
+            ) as directory:
                 host_socket = Path(directory) / "vnc.sock"
                 with VncServer(
-                    self.machine,
+                    self.container,
                     self.configuration.x11vnc,
                     host_socket,
                     self.stop_event,
@@ -190,7 +184,7 @@ class NspawnVnc:
                         return
 
                     with VncViewer(
-                        self.machine,
+                        self.container,
                         self.configuration.tigervnc,
                         host_socket,
                         self.stop_event,
@@ -198,4 +192,4 @@ class NspawnVnc:
                         viewer.wait()
         except Exception as error:
             if not self.stop_event.is_set():
-                self.machine.log(f"failed to open the VNC viewer: {error}")
+                self.container.log(f"failed to open the VNC viewer: {error}")
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40e1fb2cb913..3a1d194ce48f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -199,6 +199,7 @@ in
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
+    nspawn-x11 = runTest ./nixos-test-driver/nspawn-x11.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
index 2d412e8ee18b..52b2bf78f87a 100644
--- a/nixos/tests/nixos-test-driver/nspawn-interactive.nix
+++ b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
@@ -20,12 +20,19 @@ in
     virtualisation.vlans = [ ];
   };
 
+  containers.no-x = {
+    imports = [ ../common/x11.nix ];
+    virtualisation.vlans = [ ];
+    systemd.services.display-manager.enable = false;
+  };
+
   # Run a nested interactive driver under Xvfb, type into the container through
   # TigerVNC, and check that closing the viewer leaves the container running.
   testScript = ''
     import datetime as dt
     import os
     import subprocess
+    import time
     from collections.abc import Generator
     from contextlib import contextmanager
 
@@ -45,12 +52,34 @@ in
 
         retry(can_connect, timeout=dt.timedelta(seconds=30))
 
-    def wait_for_viewer() -> str:
-        return xdotool(
-            "search", "--sync", "--onlyvisible", "--name",
-            r"machine \(nspawn\)",
+    def search_viewer(*options: str) -> subprocess.CompletedProcess[str]:
+        return subprocess.run(
+            [
+                "${lib.getExe hostPkgs.xdotool}", "search", *options,
+                "--onlyvisible", "--name", r"machine \(nspawn\)",
+            ],
+            stdout=subprocess.PIPE,
+            text=True,
+            timeout=30,
         )
 
+    def wait_for_viewer() -> str:
+        result = search_viewer("--sync")
+        result.check_returncode()
+        return result.stdout.strip()
+
+    def wait_for_viewer_to_close() -> None:
+        def is_closed(_last_try: bool) -> bool:
+            return search_viewer().returncode == 1
+
+        retry(is_closed)
+
+    def assert_stays_stopped(machine: NspawnMachine) -> None:
+        # Allow background retries time to expose an unwanted restart.
+        for _ in range(3):
+            time.sleep(1)
+            assert not machine.is_up(), "container restarted after shutdown"
+
     def open_guest_terminal(machine: NspawnMachine) -> None:
         # Keep the shell prompt from replacing the terminal's window title.
         machine.execute("xterm -title input-test -e bash --noprofile --norc >&2 &")
@@ -121,5 +150,28 @@ in
                 xdotool("windowclose", window)
                 machine.wait_until_fails("pgrep -x x11vnc")
                 machine.succeed("test -s /tmp/viewer-input")
+
+            with subtest("shutdown closes the viewer"):
+                machine.shutdown()
+                machine.start()
+                wait_for_viewer()
+                machine.shutdown()
+                wait_for_viewer_to_close()
+                assert_stays_stopped(machine)
+
+            with subtest("guest shutdown closes the viewer"):
+                machine.start()
+                wait_for_viewer()
+                machine.execute("systemctl poweroff")
+                machine.wait_for_shutdown()
+                wait_for_viewer_to_close()
+                assert_stays_stopped(machine)
+
+            with subtest("cleanup while waiting for X11 keeps the container stopped"):
+                no_x = next(m for m in interactive.machines_nspawn if m.name == "no-x")
+                no_x.start()
+                no_x.wait_for_unit("multi-user.target")
+                no_x.release()
+                assert_stays_stopped(no_x)
   '';
 }
diff --git a/nixos/tests/nixos-test-driver/nspawn-x11.nix b/nixos/tests/nixos-test-driver/nspawn-x11.nix
new file mode 100644
index 000000000000..e96c6d2cbb36
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/nspawn-x11.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+{
+  name = "nspawn-x11";
+  meta.teams = [ lib.teams.test-driver ];
+
+  containers.machine = {
+    imports = [ ../common/x11.nix ];
+    virtualisation.vlans = [ ];
+  };
+
+  testScript = ''
+    import datetime as dt
+
+    from test_driver.errors import RequestedAssertionFailed
+
+    with subtest("waiting for X11 succeeds"):
+        machine.wait_for_x()
+
+    with subtest("waiting for X11 times out"):
+        machine.succeed("systemctl stop display-manager.service")
+        with t.assertRaises(RequestedAssertionFailed):
+            machine.wait_for_x(timeout=dt.timedelta(seconds=1))
+  '';
+}
