From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] image-test-driver: init
Date: Mon, 16 Nov 2026 22:13:40 +0000
Message-ID: <589203.patch.1a1580dda67d@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203/commits/1a1580dda67d769fd8ca148c30d5a8e95023bc3d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the driver behind the future `testers.runImageTest`.
It boots a virtual machine image and drives it from the outside, which
is what you need to test a distribution image.

This is not NixOS, so there's no module system to provision the target
system, no serial console shell to scrape and the image may not even run
bash as /bin/sh :-).

The whole API is async, because `test.thing` is async and async APIs are
increasingly a good choice for these things.

A side effect worth mentioning: because the script is a coroutine body,
`asyncio.timeout` gives us the global test deadline instead of what the
sync driver in NixOS does.

The logger, the exception types and the duration coercion are imported
from `nixos-test-driver` rather than copied. They are not specific to
NixOS machines.
---
 .../testers/image-test-driver/default.nix     |  78 +++++++
 .../image_test_driver/__init__.py             |   3 +
 .../image_test_driver/cli.py                  |  94 +++++++++
 .../image_test_driver/config.py               |  33 +++
 .../image_test_driver/driver.py               |  95 +++++++++
 .../image_test_driver/interactive.py          |  99 +++++++++
 .../image_test_driver/machine/__init__.py     |   5 +
 .../image_test_driver/machine/base.py         | 192 ++++++++++++++++++
 .../image_test_driver/machine/qemu.py         | 120 +++++++++++
 .../image_test_driver/machine/services.py     |  57 ++++++
 .../image_test_driver/testscript.py           | 123 +++++++++++
 .../testers/image-test-driver/pyproject.toml  |  35 ++++
 .../image-test-driver/tests/test_machine.py   | 156 ++++++++++++++
 .../tests/test_testscript.py                  | 135 ++++++++++++
 .../testers/test/image-test/arch.nix          |  34 ++++
 .../testers/vm-test/prepare-typecheck.py      |  39 ++++
 pkgs/top-level/all-packages.nix               |   6 +
 17 files changed, 1304 insertions(+)
 create mode 100644 pkgs/build-support/testers/image-test-driver/default.nix
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/__init__.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/cli.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/config.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/driver.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/interactive.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/machine/__init__.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/machine/base.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/machine/services.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/image_test_driver/testscript.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/pyproject.toml
 create mode 100644 pkgs/build-support/testers/image-test-driver/tests/test_machine.py
 create mode 100644 pkgs/build-support/testers/image-test-driver/tests/test_testscript.py
 create mode 100644 pkgs/build-support/testers/test/image-test/arch.nix
 create mode 100755 pkgs/build-support/testers/vm-test/prepare-typecheck.py

diff --git a/pkgs/build-support/testers/image-test-driver/default.nix b/pkgs/build-support/testers/image-test-driver/default.nix
new file mode 100644
index 000000000000..949ec0683ee6
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  python,
+  buildPythonApplication,
+  setuptools,
+  pytest,
+  pytest-asyncio,
+  ipython,
+  ruff,
+  ty,
+  # TODO: factor out common types from the nixos-test-driver into another package
+  # and depend on it here, e.g. exception, duration coercion and logger.
+  nixos-test-driver,
+  test-thing,
+  openssh,
+  vhost-device-vsock,
+  OVMF,
+  qemu_test,
+}:
+
+buildPythonApplication {
+  pname = "image-test-driver";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = ./.;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    nixos-test-driver
+    test-thing
+    ipython
+  ];
+
+  buildInputs = [
+    python
+    openssh
+    vhost-device-vsock
+    OVMF.fd
+  ];
+
+  passthru.runtimeDependencies = [
+    qemu_test
+    openssh
+    vhost-device-vsock
+    OVMF.fd
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    ruff
+    ty
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    echo "## pytest"
+    pytest -p no:cacheprovider tests
+    echo "## ty"
+    PYTHONPATH=".:$PYTHONPATH" ty check image_test_driver
+    echo "## ruff check"
+    ruff check .
+    echo "## ruff format"
+    ruff format --check --diff .
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Async test driver for virtual machine images";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raitobezarius ];
+    mainProgram = "image-test-driver";
+  };
+}
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/__init__.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/__init__.py
new file mode 100644
index 000000000000..ba624446ed17
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/__init__.py
@@ -0,0 +1,3 @@
+"""Async driver for virtual machine image tests."""
+
+__version__ = "0.1.0"
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/cli.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/cli.py
new file mode 100644
index 000000000000..635059815854
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/cli.py
@@ -0,0 +1,94 @@
+"""Command line entry point."""
+
+import argparse
+import asyncio
+import pathlib
+import sys
+
+from test_driver.errors import MachineError, RequestedAssertionFailed
+from test_driver.logger import (
+    AbstractLogger,
+    CompositeLogger,
+    LogLevel,
+    TerminalLogger,
+)
+
+from image_test_driver import config as config_module
+from image_test_driver import testscript
+from image_test_driver.driver import Driver
+
+
+def _build_parser() -> argparse.ArgumentParser:
+    parser = argparse.ArgumentParser(description="run a virtual machine image test")
+    parser.add_argument("--config", required=True, type=pathlib.Path)
+    parser.add_argument(
+        "-o",
+        "--output-directory",
+        default=pathlib.Path.cwd(),
+        type=pathlib.Path,
+        help="where artifacts copied out of the guest are written",
+    )
+    parser.add_argument(
+        "--log-level",
+        default="info",
+        choices=["debug", "info", "warning", "error"],
+    )
+    parser.add_argument(
+        "-I",
+        "--interactive",
+        action="store_true",
+        help="boot the machines and open an IPython prompt instead of testing",
+    )
+    return parser
+
+
+async def _run(args: argparse.Namespace, logger: AbstractLogger) -> None:
+    config = config_module.load(args.config)
+    args.output_directory.mkdir(parents=True, exist_ok=True)
+    async with Driver(config, logger=logger, out_dir=args.output_directory) as driver:
+        await driver.run()
+
+
+def _run_interactive(args: argparse.Namespace, logger: AbstractLogger) -> None:
+    from image_test_driver.interactive import InteractiveSession
+
+    config = config_module.load(args.config)
+    args.output_directory.mkdir(parents=True, exist_ok=True)
+    driver = Driver(config, logger=logger, out_dir=args.output_directory)
+    InteractiveSession(driver, logger).run()
+
+
+def main(argv: list[str] | None = None) -> int:
+    args = _build_parser().parse_args(argv)
+    logger: AbstractLogger = CompositeLogger([TerminalLogger()])
+    logger.set_log_level(LogLevel[args.log_level.upper()])
+    try:
+        if args.interactive:
+            _run_interactive(args, logger)
+            return 0
+        asyncio.run(_run(args, logger))
+    except testscript.ScriptError as exc:
+        logger.error(f"test script error: {exc}")
+        return 1
+    except RequestedAssertionFailed as exc:
+        logger.error(f"!!! {exc}")
+        return 1
+    except MachineError as exc:
+        logger.error(f"!!! {exc}")
+        return 1
+    except BaseExceptionGroup as group:
+        causes = [e for e in group.exceptions if not isinstance(e, ExceptionGroup)]
+        if len(causes) == 1:
+            logger.error(f"!!! {causes[0]}")
+            return 1
+        for cause in causes:
+            logger.error(f"!!! {cause}")
+        return 1
+    except Exception as exc:
+        logger.error("\n" + testscript.format_exception(exc))
+        return 1
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/config.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/config.py
new file mode 100644
index 000000000000..212046888ff3
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/config.py
@@ -0,0 +1,33 @@
+"""Driver configuration, loaded from the JSON the Nix expression represents."""
+
+import datetime as dt
+import json
+from pathlib import Path
+from typing import Any, Literal
+
+from pydantic import BaseModel, Field
+
+
+class MachineConfiguration(BaseModel):
+    name: str
+    backend: Literal["qemu", "tart"]
+    image: str
+    cpus: int = 2
+    memory: str = "2G"
+    boot: Literal["efi", "mbr"] = "efi"
+    snapshot: bool = False
+    networking: bool = False
+    credentials: dict[str, str] = Field(default_factory=dict)
+    cloud_init: dict[str, Any] | None = None
+    boot_timeout: float = 120.0
+
+
+class DriverConfiguration(BaseModel):
+    machines: dict[str, MachineConfiguration]
+    global_timeout: dt.timedelta
+    test_script: Path
+
+
+def load(path: str | Path) -> DriverConfiguration:
+    with open(path) as handle:
+        return DriverConfiguration.model_validate(json.load(handle))
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/driver.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/driver.py
new file mode 100644
index 000000000000..31b9ee112ccf
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/driver.py
@@ -0,0 +1,95 @@
+"""Run one image test script against one or more virtual machines."""
+
+import asyncio
+import contextlib
+import pathlib
+from typing import Any
+
+from test_driver.errors import MachineError
+from test_driver.logger import AbstractLogger
+
+from image_test_driver import config as config_module
+from image_test_driver import testscript
+from image_test_driver.machine.base import BaseMachine
+from image_test_driver.machine.qemu import QemuMachine
+
+
+def make_machine(
+    machine_config: config_module.MachineConfiguration,
+    *,
+    logger: AbstractLogger,
+    out_dir: pathlib.Path,
+) -> BaseMachine:
+    """Instantiate the backend for a given machine configuration."""
+    if machine_config.backend == "qemu":
+        return QemuMachine(
+            name=machine_config.name,
+            image=machine_config.image,
+            logger=logger,
+            out_dir=out_dir,
+            cpus=machine_config.cpus,
+            memory=machine_config.memory,
+            boot=machine_config.boot,
+            snapshot=machine_config.snapshot,
+            networking=machine_config.networking,
+            credentials=machine_config.credentials,
+            cloud_init=machine_config.cloud_init,
+            timeout=machine_config.boot_timeout,
+        )
+    raise ValueError(f"unknown backend {machine_config.backend!r}")
+
+
+class Driver:
+    def __init__(
+        self,
+        config: config_module.DriverConfiguration,
+        *,
+        logger: AbstractLogger,
+        out_dir: pathlib.Path,
+    ) -> None:
+        self.config = config
+        self.logger = logger
+        self.out_dir = out_dir
+        self.machines: dict[str, BaseMachine] = {}
+        self._exit_stack: contextlib.AsyncExitStack | None = None
+
+    async def __aenter__(self) -> "Driver":
+        self._exit_stack = contextlib.AsyncExitStack()
+        await self._exit_stack.__aenter__()
+        # A machine's lifetime is the whole test.
+        for name, machine_config in self.config.machines.items():
+            machine = make_machine(
+                machine_config, logger=self.logger, out_dir=self.out_dir
+            )
+            self.machines[name] = await self._exit_stack.enter_async_context(machine)
+        return self
+
+    async def __aexit__(self, *exc_info: Any) -> None:
+        assert self._exit_stack is not None
+        await self._exit_stack.__aexit__(*exc_info)
+
+    def symbols(self) -> dict[str, Any]:
+        """The globals a test script sees."""
+        symbols: dict[str, Any] = {
+            "asyncio": asyncio,
+            "driver": self,
+            "machines": list(self.machines.values()),
+        }
+        symbols.update(self.machines)
+        if len(self.machines) == 1 and "machine" not in symbols:
+            symbols["machine"] = next(iter(self.machines.values()))
+        return symbols
+
+    async def run(self) -> None:
+        source = self.config.test_script.read_text()
+        timeout_seconds = self.config.global_timeout.total_seconds()
+        self.logger.info(
+            f"Test will time out and terminate in {timeout_seconds} seconds"
+        )
+        try:
+            async with asyncio.timeout(timeout_seconds):
+                await testscript.run_test_script(source, self.symbols())
+        except TimeoutError:
+            raise MachineError(
+                f"the test did not finish within {timeout_seconds} seconds"
+            ) from None
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/interactive.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/interactive.py
new file mode 100644
index 000000000000..5dbe4d000d55
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/interactive.py
@@ -0,0 +1,99 @@
+"""Interactive session for debugging an image test.
+
+IPython's `loop_runner` hook forwards awaited expressions to the driver's loop,
+so `await machine.succeed(...)` works.
+"""
+
+import asyncio
+import threading
+from typing import Any
+
+from test_driver.logger import AbstractLogger
+
+
+class InteractiveSession:
+    """Run the driver's event loop in a thread and hand the prompt to IPython.
+
+    Usage:
+
+        session = InteractiveSession(driver)
+        session.run()          # returns when the user exits the prompt
+
+    The machines stay up for the whole session, so after leaving the prompt the
+    VM is still running and can be reached with the ssh command the driver
+    prints.
+    """
+
+    def __init__(self, driver: Any, logger: AbstractLogger) -> None:
+        self.driver = driver
+        self.logger = logger
+        self.loop = asyncio.new_event_loop()
+        self._ready = threading.Event()
+        self._thread: threading.Thread | None = None
+
+    def _run_loop(self) -> None:
+        asyncio.set_event_loop(self.loop)
+        self.loop.call_soon(self._ready.set)
+        self.loop.run_forever()
+
+    def start(self) -> None:
+        if self._thread is not None:
+            return
+        self._thread = threading.Thread(
+            target=self._run_loop, name="image-test-loop", daemon=True
+        )
+        self._thread.start()
+        self._ready.wait()
+
+    def stop(self) -> None:
+        if self._thread is None:
+            return
+        self.loop.call_soon_threadsafe(self.loop.stop)
+        self._thread.join()
+        self._thread = None
+
+    def submit(self, coroutine: Any) -> Any:
+        """Run a coroutine on the driver loop and wait for its result."""
+        future = asyncio.run_coroutine_threadsafe(coroutine, self.loop)
+        return future.result()
+
+    async def _enter_machines(self) -> None:
+        await self.driver.__aenter__()
+
+    async def _exit_machines(self) -> None:
+        await self.driver.__aexit__(None, None, None)
+
+    def run(self) -> None:
+        self.start()
+        try:
+            self.submit(self._enter_machines())
+            namespace = self.driver.symbols()
+            self._run_prompt(namespace)
+        finally:
+            try:
+                self.submit(self._exit_machines())
+            finally:
+                self.stop()
+            self._print_shutdown(self.driver)
+
+    def _run_prompt(self, namespace: dict[str, Any]) -> None:
+        import IPython
+        from IPython.core.interactiveshell import InteractiveShell
+
+        shell = InteractiveShell.instance()
+        shell.user_ns.update(namespace)
+        shell.loop_runner = self.submit
+        shell.autoawait = True
+
+        self.logger.info(
+            "The machines are running. Commands are coroutines, so prefix them "
+            "with `await`, e.g. `await machine.succeed('true')`."
+        )
+        try:
+            IPython.embed(user_ns=shell.user_ns, using=shell)
+        except TypeError:
+            IPython.embed(user_ns=shell.user_ns)
+
+    def _print_shutdown(self, driver: Any) -> None:
+        for name in driver.machines:
+            self.logger.info(f"machine {name} has been shut down")
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/__init__.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/__init__.py
new file mode 100644
index 000000000000..c6823ba10fa6
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/__init__.py
@@ -0,0 +1,5 @@
+"""Machine handles."""
+
+from image_test_driver.machine.base import BaseMachine
+
+__all__ = ["BaseMachine"]
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/base.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/base.py
new file mode 100644
index 000000000000..0df01b52628c
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/base.py
@@ -0,0 +1,192 @@
+"""The machine handle a test script drives.
+
+The method names match the NixOS test driver's, but every method is a coroutine.
+"""
+
+import asyncio
+import contextlib
+import datetime as dt
+import shlex
+from collections.abc import AsyncGenerator
+from typing import Any, Self
+
+from test_driver.duration import Duration, as_seconds
+from test_driver.errors import MachineError, RequestedAssertionFailed
+from test_driver.logger import AbstractLogger
+
+# Re-exported so a test script only has to import one module.
+__all__ = ["BaseMachine", "MachineError", "RequestedAssertionFailed"]
+
+
+class BaseMachine:
+    """Transport-level operations shared by every backend.
+
+    See the `NotImplementedError`-raising function for what is required to implement.
+    """
+
+    name: str
+    logger: AbstractLogger
+
+    def __init__(self, *, name: str, logger: AbstractLogger, out_dir: Any) -> None:
+        self.name = name
+        self.logger = logger
+        self.out_dir = out_dir
+
+    def log(self, message: str) -> None:
+        self.logger.log(message, {"machine": self.name})
+
+    def nested(self, message: str, attrs: dict[str, str] | None = None):
+        return self.logger.nested(message, {"machine": self.name, **(attrs or {})})
+
+    @contextlib.asynccontextmanager
+    async def subtest(self, name: str) -> AsyncGenerator[None]:
+        """Group log output under a heading, the way NixOS tests do."""
+        with self.logger.subtest(name):
+            yield
+
+    async def _run(
+        self, argv: list[str], *, input: bytes | None = None
+    ) -> tuple[int, bytes]:
+        raise NotImplementedError
+
+    async def start(self) -> None:
+        raise NotImplementedError
+
+    async def shutdown(self) -> None:
+        raise NotImplementedError
+
+    async def execute(
+        self,
+        command: str,
+        *,
+        deadline: Duration | None = dt.timedelta(minutes=15),
+    ) -> tuple[int, str]:
+        """Run a shell command, returning `(status, output)`.
+
+        The command runs under `bash -c 'set -euo pipefail; ...'` so that the
+        shell semantics match the NixOS driver's.
+        """
+        script = f"set -euo pipefail; {command}"
+        argv = ["bash", "-c", script]
+        try:
+            if deadline is None:
+                status, output = await self._run(argv)
+            else:
+                async with asyncio.timeout(as_seconds(deadline)):
+                    status, output = await self._run(argv)
+        except TimeoutError as exc:
+            assert deadline is not None  # only the branch above can time out
+            raise MachineError(
+                f"{self.name}: command timed out after {as_seconds(deadline)}s: "
+                f"{command}"
+            ) from exc
+        return status, output.decode(errors="replace")
+
+    async def succeed(
+        self,
+        command: str,
+        *,
+        deadline: Duration | None = dt.timedelta(minutes=15),
+    ) -> str:
+        """Run a command, raising if its exit status is not zero."""
+        with self.nested(f"must succeed: {command}"):
+            status, output = await self.execute(command, deadline=deadline)
+            if status != 0:
+                self.log(f"output: {output}")
+                raise RequestedAssertionFailed(
+                    f"command `{command}` failed (exit code {status})"
+                )
+            return output
+
+    async def fail(
+        self,
+        command: str,
+        *,
+        deadline: Duration | None = dt.timedelta(minutes=15),
+    ) -> str:
+        """Run a command, raising if its exit status *is* zero."""
+        with self.nested(f"must fail: {command}"):
+            status, output = await self.execute(command, deadline=deadline)
+            if status == 0:
+                raise RequestedAssertionFailed(
+                    f"command `{command}` unexpectedly succeeded"
+                )
+            return output
+
+    async def wait_until_succeeds(
+        self,
+        command: str,
+        *,
+        deadline: Duration = dt.timedelta(minutes=15),
+        interval: float = 1.0,
+    ) -> str:
+        """Retry a command until it succeeds or the timeout expires."""
+        with self.nested(
+            f"waiting for success: {command} (deadline {as_seconds(deadline)}s)"
+        ):
+            _until = asyncio.get_running_loop().time() + as_seconds(deadline)
+            last_output = ""
+            while True:
+                status, last_output = await self.execute(command, deadline=None)
+                if status == 0:
+                    return last_output
+                if asyncio.get_running_loop().time() >= _until:
+                    self.log(f"last output: {last_output}")
+                    raise RequestedAssertionFailed(
+                        f"command `{command}` did not succeed within "
+                        f"{as_seconds(deadline)}s"
+                    )
+                await asyncio.sleep(interval)
+
+    async def wait_until_fails(
+        self,
+        command: str,
+        *,
+        deadline: Duration = dt.timedelta(minutes=15),
+        interval: float = 1.0,
+    ) -> str:
+        """Retry a command until it fails or the timeout expires."""
+        with self.nested(
+            f"waiting for failure: {command} (deadline {as_seconds(deadline)}s)"
+        ):
+            _until = asyncio.get_running_loop().time() + as_seconds(deadline)
+            while True:
+                status, output = await self.execute(command, deadline=None)
+                if status != 0:
+                    return output
+                if asyncio.get_running_loop().time() >= _until:
+                    raise RequestedAssertionFailed(
+                        f"command `{command}` still succeeded after "
+                        f"{as_seconds(deadline)}s"
+                    )
+                await asyncio.sleep(interval)
+
+    async def wait_for_file(
+        self,
+        path: str,
+        *,
+        deadline: Duration = dt.timedelta(minutes=15),
+    ) -> None:
+        await self.wait_until_succeeds(
+            f"test -e {shlex.quote(path)}", deadline=deadline
+        )
+
+    async def sleep(self, duration: Duration) -> None:
+        """Sleep in guest time"""
+        await self.succeed(f"sleep {as_seconds(duration)}")
+
+    async def copy_from_host(self, source: str, target: str) -> None:
+        raise NotImplementedError
+
+    async def copy_from_machine(self, source: str, target_dir: str = "") -> None:
+        raise NotImplementedError
+
+    async def reboot(self) -> None:
+        raise NotImplementedError
+
+    async def __aenter__(self) -> Self:
+        await self.start()
+        return self
+
+    async def __aexit__(self, *exc_info: Any) -> None:
+        await self.shutdown()
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py
new file mode 100644
index 000000000000..f35eb5e339d2
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py
@@ -0,0 +1,120 @@
+import pathlib
+from typing import Any, Literal
+
+import testthing
+from test_driver.errors import MachineError
+
+from image_test_driver.machine.base import BaseMachine
+from image_test_driver.machine.services import SystemdMachine
+
+
+class QemuMachine(SystemdMachine, BaseMachine):
+    """A cloud image booted by `test.thing`."""
+
+    def __init__(
+        self,
+        *,
+        name: str,
+        image: str,
+        logger: Any,
+        out_dir: Any,
+        cpus: int = 2,
+        memory: str = "2G",
+        boot: Literal["efi", "mbr"] = "efi",
+        snapshot: bool = False,
+        networking: bool = False,
+        credentials: dict[str, str] | None = None,
+        cloud_init: dict[str, object] | None = None,
+        timeout: float = 120.0,
+    ) -> None:
+        super().__init__(name=name, logger=logger, out_dir=out_dir)
+        self.image = image
+        self.cpus = cpus
+        self.memory = memory
+        self.boot = boot
+        self.snapshot = snapshot
+        self.networking = networking
+        self.credentials = credentials or {}
+        self.cloud_init = cloud_init
+        self.timeout = timeout
+        self._ipc: Any = None
+        self._vm: Any = None
+
+    async def start(self) -> None:
+        with self.nested("starting VM"):
+            self._ipc = testthing.IpcDirectory()
+            ipc = self._ipc.__enter__()
+            ui = testthing.UI(status_messages=False, verbose=False)
+            self._vm = testthing.VirtualMachine(
+                pathlib.Path(self.image),
+                ipc=ipc,
+                boot=self.boot,
+                credentials=self.credentials,
+                cpus=self.cpus,
+                memory=self.memory,
+                networks=(testthing.Network.user(),) if self.networking else (),
+                cloud_init_user_data=self.cloud_init,
+                snapshot=self.snapshot,
+                timeout=self.timeout,
+                ui=ui,
+            )
+            await self._vm.__aenter__()
+
+    async def shutdown(self) -> None:
+        if self._vm is not None:
+            with self.nested("shutting down VM"):
+                await self._vm.__aexit__(None, None, None)
+            self._vm = None
+        if self._ipc is not None:
+            self._ipc.__exit__(None, None, None)
+            self._ipc = None
+
+    async def _run(
+        self, argv: list[str], *, input: bytes | None = None
+    ) -> tuple[int, bytes]:
+        assert self._vm is not None, "machine is not running"
+        command = argv[-1]
+        try:
+            output = await self._vm.execute(
+                command, input=input or b"", check=True, stdin=None
+            )
+        except testthing.SubprocessError as exc:
+            return exc.returncode, exc.output or b""
+        return 0, output.encode()
+
+    async def copy_from_host(self, source: str, target: str) -> None:
+        """Copy a local file to `target` in the guest."""
+        assert self._vm is not None, "machine is not running"
+        local = pathlib.Path(source)
+        destination = pathlib.PurePosixPath(target)
+        remote_directory = str(destination.parent)
+
+        await self._vm.upload(local, target_directory=remote_directory)
+
+        uploaded = destination.parent / local.name
+        if str(uploaded) != str(destination):
+            # We avoid `mv x x` by comparing first.
+            await self._vm.execute("mv", str(uploaded), str(destination))
+
+    async def copy_from_machine(self, source: str, target_dir: str = "") -> None:
+        """Copy a guest file into the test output, under `target_dir`."""
+        assert self._vm is not None, "machine is not running"
+        # We do lexical checks here because `resolve()` would interact with the
+        # filesystem. It's not meant to be a security check but a help for
+        # genuine mistakes.
+        if (
+            pathlib.PurePosixPath(target_dir).is_absolute()
+            or ".." in pathlib.PurePosixPath(target_dir).parts
+        ):
+            raise MachineError(
+                f"{self.name}: refusing to write outside the output directory: "
+                f"{target_dir!r}"
+            )
+        destination = pathlib.Path(self.out_dir) / target_dir
+        destination.mkdir(parents=True, exist_ok=True)
+        await self._vm.scp(f"{self._vm.get_id()}:{source}", destination)
+
+    async def reboot(self) -> None:
+        assert self._vm is not None, "machine is not running"
+        with self.nested("rebooting VM"):
+            await self._vm.reboot()
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/services.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/services.py
new file mode 100644
index 000000000000..ab741be95161
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/services.py
@@ -0,0 +1,57 @@
+"""systemd helpers for Linux guests."""
+
+import datetime as dt
+import shlex
+
+from test_driver.duration import Duration
+from test_driver.errors import MachineError, RequestedAssertionFailed
+
+from image_test_driver.machine.base import BaseMachine
+
+
+class _MachineProtocol(BaseMachine):
+    """A typing aid: the parts of `BaseMachine` the mixins use."""
+
+
+class SystemdMachine(_MachineProtocol):
+    """systemd helpers, for Linux guests."""
+
+    async def systemctl(self, query: str, user: str | None = None) -> tuple[int, str]:
+        if user is None:
+            return await self.execute(f"systemctl {query}")
+        quoted = shlex.quote(query)
+        return await self.execute(
+            f"XDG_RUNTIME_DIR=/run/user/$(id -u {user}) "
+            f"su -l {user} -c 'systemctl --user {quoted}'"
+        )
+
+    async def wait_for_unit(
+        self,
+        unit: str,
+        *,
+        deadline: Duration = dt.timedelta(minutes=15),
+    ) -> None:
+        await self.wait_until_succeeds(
+            f"systemctl is-active --quiet {shlex.quote(unit)}", deadline=deadline
+        )
+
+    async def require_unit_state(
+        self, unit: str, require_state: str = "active"
+    ) -> None:
+        status, output = await self.execute(
+            f"systemctl show --property=ActiveState --value {shlex.quote(unit)}"
+        )
+        if status != 0:
+            raise MachineError(f"{self.name}: cannot query unit {unit}")
+        state = output.strip()
+        if state != require_state:
+            raise RequestedAssertionFailed(
+                f"Expected unit '{unit}' to be in state '{require_state}' "
+                f"but it is in state '{state}'"
+            )
+
+    async def start_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
+        return await self.systemctl(f"start {jobname}", user)
+
+    async def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
+        return await self.systemctl(f"stop {jobname}", user)
diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/testscript.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/testscript.py
new file mode 100644
index 000000000000..a013e219fb1d
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/image_test_driver/testscript.py
@@ -0,0 +1,123 @@
+"""Compile a test script whose top level may contain `await`.
+
+`exec()` rejects a module with a top-level `await`, so the script is wrapped in
+an `async def` and compiled as one coroutine. Wrapping through the AST rather
+than by rewriting text keeps the author's line numbers intact.
+"""
+
+import ast
+import linecache
+from collections.abc import Awaitable, Callable
+from types import TracebackType
+from typing import Any
+
+SCRIPT_FILENAME = "<image-test>"
+
+
+class ScriptError(Exception):
+    """A test script could not be compiled."""
+
+    def __init__(
+        self, message: str, *, lineno: int | None = None, text: str | None = None
+    ):
+        self.lineno = lineno
+        self.text = text
+        if lineno is not None:
+            message = f"{SCRIPT_FILENAME}:{lineno}: {message}"
+        super().__init__(message)
+
+
+def _check_has_await(module: ast.Module) -> None:
+    """Reject a script that never awaits anything."""
+    if not any(isinstance(node, ast.Await) for node in ast.walk(module)):
+        raise ScriptError(
+            "this test script contains no `await`.\n"
+            "Image tests use an async API, so a command must be awaited, e.g.\n"
+            '    await machine.succeed("true")\n'
+            "If this is a synchronous NixOS test, it should use `testers.runNixOSTest`."
+        )
+
+
+def compile_test_script(
+    source: str, namespace: dict[str, Any] | None = None
+) -> Callable[[], Awaitable[None]]:
+    """Compile `source` into a zero-argument callable returning a coroutine."""
+    try:
+        module = ast.parse(source, filename=SCRIPT_FILENAME, mode="exec")
+    except SyntaxError as exc:
+        raise ScriptError(
+            exc.msg, lineno=exc.lineno, text=(exc.text or "").rstrip()
+        ) from exc
+
+    _check_has_await(module)
+
+    body = module.body or [ast.Pass()]
+    wrapper = ast.AsyncFunctionDef(
+        name="__image_test__",
+        args=ast.arguments(
+            posonlyargs=[],
+            args=[],
+            vararg=None,
+            kwonlyargs=[],
+            kw_defaults=[],
+            kwarg=None,
+            defaults=[],
+        ),
+        body=body,
+        decorator_list=[],
+        returns=None,
+        type_comment=None,
+        type_params=[],
+    )
+    new_module = ast.Module(body=[wrapper], type_ignores=[])
+    ast.fix_missing_locations(new_module)
+
+    try:
+        code = compile(new_module, SCRIPT_FILENAME, "exec")
+    except SyntaxError as exc:
+        raise ScriptError(
+            exc.msg, lineno=exc.lineno, text=(exc.text or "").rstrip()
+        ) from exc
+
+    linecache.cache[SCRIPT_FILENAME] = (
+        len(source),
+        None,
+        source.splitlines(keepends=True),
+        SCRIPT_FILENAME,
+    )
+
+    namespace = dict(namespace or {})
+    exec(code, namespace)
+
+    return namespace["__image_test__"]
+
+
+def extract_script_frames(tb: TracebackType | None) -> list[Any]:
+    """Return the traceback frames that belong to the test script."""
+    frames = []
+    while tb is not None:
+        if tb.tb_frame.f_code.co_filename == SCRIPT_FILENAME:
+            frames.append(tb)
+        tb = tb.tb_next
+    return frames
+
+
+def format_exception(exc: BaseException) -> str:
+    """Format the test script's part of a traceback, plus the exception."""
+    import traceback
+
+    lines = ["Traceback (most recent call last):"]
+    for tb in extract_script_frames(exc.__traceback__):
+        for line in traceback.format_list(traceback.extract_tb(tb)):
+            lines.append(line.rstrip())
+    lines.append("".join(traceback.format_exception_only(type(exc), exc)).rstrip())
+    return "\n".join(lines)
+
+
+async def run_test_script(
+    source: str,
+    namespace: dict[str, Any],
+) -> None:
+    """Compile and run `source` inside the current event loop."""
+    coroutine_function = compile_test_script(source, namespace)
+    await coroutine_function()
diff --git a/pkgs/build-support/testers/image-test-driver/pyproject.toml b/pkgs/build-support/testers/image-test-driver/pyproject.toml
new file mode 100644
index 000000000000..f36fbe265a25
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/pyproject.toml
@@ -0,0 +1,35 @@
+[build-system]
+requires = ["setuptools>=68"]
+build-backend = "setuptools.build_meta"
+
+[project]
+name = "image-test-driver"
+version = "0.1.0"
+description = "Async test driver for virtual machine images"
+requires-python = ">= 3.12"
+authors = [
+  { name = "Raito Bezarius", email = "masterancpp@gmail.com" }
+]
+
+[project.scripts]
+image-test-driver = "image_test_driver.cli:main"
+
+[tool.setuptools]
+packages = [
+  "image_test_driver",
+  "image_test_driver.machine",
+]
+
+[tool.pytest.ini_options]
+asyncio_mode = "auto"
+testpaths = ["tests"]
+
+[tool.ruff]
+target-version = "py312"
+line-length = 88
+
+[tool.ruff.lint]
+select = ["E", "F", "I", "UP", "B", "ASYNC"]
+
+[tool.ty.src]
+include = ["image_test_driver"]
diff --git a/pkgs/build-support/testers/image-test-driver/tests/test_machine.py b/pkgs/build-support/testers/image-test-driver/tests/test_machine.py
new file mode 100644
index 000000000000..f3f43826cf93
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/tests/test_machine.py
@@ -0,0 +1,156 @@
+import asyncio
+
+import pytest
+from test_driver.errors import RequestedAssertionFailed
+from test_driver.logger import CompositeLogger
+
+from image_test_driver.machine.base import BaseMachine
+
+logger = CompositeLogger([])
+
+
+class FakeMachine(BaseMachine):
+    """A machine whose `_run` answers from a script instead of a VM."""
+
+    def __init__(self, replies):
+        super().__init__(name="fake", logger=logger, out_dir=None)
+        self.replies = list(replies)
+        self.calls: list[list[str]] = []
+
+    async def _run(self, argv, *, input=None):
+        self.calls.append(argv)
+        if not self.replies:
+            raise AssertionError(f"unexpected call: {argv}")
+        return self.replies.pop(0)
+
+    async def start(self):
+        pass
+
+    async def shutdown(self):
+        pass
+
+
+async def test_succeed_returns_output():
+    m = FakeMachine([(0, b"hello\n")])
+    assert await m.succeed("echo hello") == "hello\n"
+
+
+async def test_succeed_raises_on_nonzero():
+    m = FakeMachine([(1, b"boom\n")])
+    with pytest.raises(RequestedAssertionFailed, match="exit code 1"):
+        await m.succeed("false")
+
+
+async def test_fail_requires_nonzero():
+    m = FakeMachine([(0, b"")])
+    with pytest.raises(RequestedAssertionFailed, match="unexpectedly succeeded"):
+        await m.fail("true")
+
+
+async def test_commands_are_bash_with_pipefail():
+    m = FakeMachine([(0, b"")])
+    await m.succeed("true")
+    (argv,) = m.calls
+    assert argv[:2] == ["bash", "-c"]
+    assert argv[2].startswith("set -euo pipefail; ")
+
+
+async def test_execute_returns_status_and_output():
+    m = FakeMachine([(7, b"partial")])
+    assert await m.execute("exit 7") == (7, "partial")
+
+
+async def test_wait_until_succeeds_retries():
+    m = FakeMachine([(1, b"no"), (1, b"no"), (0, b"yes")])
+    assert await m.wait_until_succeeds("probe", interval=0.01) == "yes"
+
+
+async def test_wait_until_succeeds_times_out():
+    m = FakeMachine([(1, b"never")] * 1000)
+    with pytest.raises(RequestedAssertionFailed, match="did not succeed"):
+        await m.wait_until_succeeds("probe", deadline=0.05, interval=0.01)
+
+
+async def test_execute_timeout_is_reported():
+    class SlowMachine(FakeMachine):
+        async def _run(self, argv, *, input=None):
+            await asyncio.sleep(5)
+            return (0, b"")
+
+    m = SlowMachine([])
+    with pytest.raises(Exception, match="timed out"):
+        await m.execute("sleep 100", deadline=0.05)
+
+
+async def test_sleep_happens_in_guest_time():
+    m = FakeMachine([(0, b"")])
+    await m.sleep(2)
+    assert "sleep 2.0" in m.calls[0][2]
+
+
+class FakeVM:
+    """Just enough of `testthing.VirtualMachine` to observe what is asked."""
+
+    def __init__(self):
+        self.uploaded: list[tuple[str, str]] = []
+        self.executed: list[tuple[str, ...]] = []
+        self.scp_calls: list[tuple[str, str]] = []
+
+    async def upload(self, path, *, target_directory):
+        self.uploaded.append((str(path), target_directory))
+
+    async def execute(self, *args):
+        self.executed.append(tuple(str(a) for a in args))
+        return ""
+
+    async def scp(self, *args):
+        self.scp_calls.append(tuple(str(a) for a in args))
+
+    def get_id(self):
+        return "vm-id"
+
+
+def make_qemu(tmp_path):
+    from image_test_driver.machine.qemu import QemuMachine
+
+    machine = QemuMachine(name="vm", image="/img", logger=logger, out_dir=tmp_path)
+    machine._vm = FakeVM()
+    return machine
+
+
+async def test_copy_from_host_renames_when_name_differs(tmp_path):
+    machine = make_qemu(tmp_path)
+    source = tmp_path / "payload.txt"
+    source.write_text("x")
+
+    await machine.copy_from_host(str(source), "/tmp/renamed.txt")
+
+    vm = machine._vm
+    assert vm.uploaded == [(str(source), "/tmp")]
+    assert vm.executed == [("mv", "/tmp/payload.txt", "/tmp/renamed.txt")]
+
+
+async def test_copy_from_host_does_not_move_onto_itself(tmp_path):
+    """A same-name target must not produce `mv x x`, which fails."""
+    machine = make_qemu(tmp_path)
+    source = tmp_path / "payload.txt"
+    source.write_text("x")
+
+    await machine.copy_from_host(str(source), "/tmp/payload.txt")
+
+    vm = machine._vm
+    assert vm.uploaded == [(str(source), "/tmp")]
+    assert vm.executed == []
+
+
+async def test_copy_from_machine_rejects_parent_traversal(tmp_path):
+    machine = make_qemu(tmp_path)
+    with pytest.raises(Exception, match="outside the output directory"):
+        await machine.copy_from_machine("/etc/os-release", "../escape")
+
+
+async def test_copy_from_machine_writes_under_the_output_dir(tmp_path):
+    machine = make_qemu(tmp_path)
+    await machine.copy_from_machine("/etc/os-release", "guests")
+    assert (tmp_path / "guests").is_dir()
+    assert machine._vm.scp_calls
diff --git a/pkgs/build-support/testers/image-test-driver/tests/test_testscript.py b/pkgs/build-support/testers/image-test-driver/tests/test_testscript.py
new file mode 100644
index 000000000000..a1d7a96d89a0
--- /dev/null
+++ b/pkgs/build-support/testers/image-test-driver/tests/test_testscript.py
@@ -0,0 +1,135 @@
+import asyncio
+
+import pytest
+
+from image_test_driver.testscript import (
+    ScriptError,
+    compile_test_script,
+    format_exception,
+    run_test_script,
+)
+
+
+def run(source, **namespace):
+    async def go():
+        return await run_test_script(source, {"asyncio": asyncio, **namespace})
+
+    return asyncio.run(go())
+
+
+def test_awaits_at_top_level():
+    seen = []
+
+    async def record(value):
+        seen.append(value)
+
+    run("await record(1)\nawait record(2)\n", record=record)
+    assert seen == [1, 2]
+
+
+def test_definitions_and_sync_code_run():
+    run(
+        "def double(x):\n"
+        "    return x * 2\n"
+        "\n"
+        "assert double(2) == 4\n"
+        "await asyncio.sleep(0)\n"
+    )
+
+
+def test_script_without_await_is_rejected():
+    with pytest.raises(ScriptError, match="no `await`"):
+        compile_test_script("machine.succeed('true')\n")
+
+
+def test_rejection_points_at_nixos_tests():
+    with pytest.raises(ScriptError, match="runNixOSTest"):
+        compile_test_script("print('hi')\n")
+
+
+def test_syntax_error_reports_line():
+    with pytest.raises(ScriptError) as excinfo:
+        compile_test_script("await asyncio.sleep(0)\ndef (:\n")
+    assert excinfo.value.lineno == 2
+
+
+def test_traceback_shows_the_script_line_and_source():
+    async def boom():
+        raise ValueError("nope")
+
+    async def go():
+        try:
+            await run_test_script(
+                "await asyncio.sleep(0)\nawait boom()\n",
+                {"asyncio": asyncio, "boom": boom},
+            )
+        except ValueError as exc:
+            return format_exception(exc)
+        raise AssertionError("expected a failure")
+
+    text = asyncio.run(go())
+    assert "<image-test>" in text
+    assert "line 2" in text
+    assert "await boom()" in text
+    assert "base_events" not in text
+
+
+async def test_subtest_groups_but_propagates():
+    class Machine:
+        pass
+
+    from test_driver.logger import CompositeLogger
+
+    from image_test_driver.machine.base import BaseMachine
+
+    machine = BaseMachine(name="m", logger=CompositeLogger([]), out_dir=None)
+    async with machine.subtest("outer"):
+        pass
+
+    with pytest.raises(RuntimeError):
+        async with machine.subtest("failing"):
+            raise RuntimeError("boom")
+
+
+def write_config(tmp_path, script):
+    import json
+
+    config = tmp_path / "config.json"
+    config.write_text(
+        json.dumps({"machines": {}, "global_timeout": 30, "test_script": str(script)})
+    )
+    return config
+
+
+def test_failing_script_exits_nonzero(tmp_path):
+    """A failing test must fail the build."""
+    import subprocess
+    import sys
+
+    script = tmp_path / "script.py"
+    script.write_text("await asyncio.sleep(0)\nraise AssertionError('nope')\n")
+    config = write_config(tmp_path, script)
+    proc = subprocess.run(
+        [sys.executable, "-m", "image_test_driver.cli", "--config", str(config)],
+        capture_output=True,
+        text=True,
+    )
+    assert proc.returncode == 1, proc.stdout + proc.stderr
+    assert "AssertionError: nope" in proc.stderr
+    assert "<image-test>" in proc.stderr
+    assert "base_events" not in proc.stderr
+
+
+def test_passing_script_exits_zero(tmp_path):
+    import subprocess
+    import sys
+
+    script = tmp_path / "script.py"
+    script.write_text("await asyncio.sleep(0)\n")
+    config = write_config(tmp_path, script)
+    proc = subprocess.run(
+        [sys.executable, "-m", "image_test_driver.cli", "--config", str(config)],
+        capture_output=True,
+        text=True,
+    )
+    assert proc.returncode == 0, proc.stdout + proc.stderr
diff --git a/pkgs/build-support/testers/test/image-test/arch.nix b/pkgs/build-support/testers/test/image-test/arch.nix
new file mode 100644
index 000000000000..65d29a1582bb
--- /dev/null
+++ b/pkgs/build-support/testers/test/image-test/arch.nix
@@ -0,0 +1,34 @@
+{
+  pkgs,
+  ...
+}:
+
+# The flagship example: running NixOS-like tests over Arch Linux.
+# The Arch Linux image is not built (yet?) by nixpkgs!
+
+pkgs.testers.runImageTest {
+  name = "arch-cloud";
+
+  machines.machine = {
+    image = pkgs.arch-cloud-image;
+    cpus = 2;
+    memory = "2G";
+    # The first boot grows the filesystem and regenerates initramfs state.
+    bootTimeout = 300;
+  };
+
+  globalTimeout = 900;
+
+  testScript = ''
+    out = await machine.succeed("grep '^ID=' /etc/os-release")
+    assert "ID=arch" in out, out
+
+    await machine.succeed("systemctl is-active sshd-vsock.socket")
+
+    async with machine.subtest("file transfer round-trip"):
+      await machine.copy_from_host("${./hello.txt}", "/tmp/hello.txt")
+      content = await machine.succeed("cat /tmp/hello.txt")
+      assert content.strip() == "hello from the host"
+      await machine.copy_from_machine("/etc/os-release", "guests")
+  '';
+}
diff --git a/pkgs/build-support/testers/vm-test/prepare-typecheck.py b/pkgs/build-support/testers/vm-test/prepare-typecheck.py
new file mode 100755
index 000000000000..a18bdcce20f5
--- /dev/null
+++ b/pkgs/build-support/testers/vm-test/prepare-typecheck.py
@@ -0,0 +1,39 @@
+#!/usr/bin/env python3
+"""Prepare an image test script for type checking and linting."""
+
+import argparse
+import pathlib
+import sys
+
+
+def wrap(source: str) -> tuple[str, int]:
+    """Return the source as an async function body and the line offset."""
+    lines = source.splitlines(keepends=True)
+    body = "".join(f"    {line}" if line.strip() else line for line in lines)
+    wrapped = f"async def __image_test__() -> None:\n{body}"
+    return wrapped, 1
+
+
+def main() -> int:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("prepend", type=pathlib.Path)
+    parser.add_argument("script", type=pathlib.Path)
+    parser.add_argument("output", type=pathlib.Path)
+    args = parser.parse_args()
+
+    prelude = args.prepend.read_text()
+    wrapped, offset = wrap(args.script.read_text())
+    args.output.write_text(prelude + "\n" + wrapped)
+
+    prelude_lines = prelude.count("\n") + 1
+    total_offset = prelude_lines + offset
+    sys.stderr.write(
+        f"Type checking the test script; reported line numbers are offset by "
+        f"{total_offset} (the stub header). Subtract {total_offset} to get the "
+        f"line in the test script.\n"
+    )
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfa53e092419..a79c65e9271f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -209,6 +209,12 @@ with pkgs;
     systemd = pkgs.systemd;
   };
 
+  image-test-driver = pkgs.python3Packages.callPackage ../build-support/testers/image-test-driver {
+    # The driver imports test_driver.{logger,errors,duration} from the NixOS
+    # driver.
+    inherit (pkgs) nixos-test-driver test-thing;
+  };
+
   ### Push NixOS tests inside the fixed point
 
   # See also allTestsForSystem in nixos/release.nix
