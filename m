From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: wait for the TAP device of each VLAN
Date: Sun, 29 Nov 2026 20:18:12 +0000
Message-ID: <595205.patch.0ce09eb0bc05@nixpkgs.nixlore.dev>
In-Reply-To: <595205@nixpkgs.nixlore.dev>
References: <595205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595205/commits/0ce09eb0bc05076723b54db06796759b3ea3926b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the systemd-nspawn test driver await the VLANs' TAP device.
Before this change, containers might start before the device became
available, without warning it was missing.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/lib/test-driver/default.nix             |  1 +
 nixos/lib/test-driver/src/test_driver/vlan.py | 30 ++++++++++
 nixos/lib/test-driver/src/tests/test_vlan.py  | 57 +++++++++++++++++++
 3 files changed, 88 insertions(+)
 create mode 100644 nixos/lib/test-driver/src/tests/test_vlan.py

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 19f988ba87b4..6c63d7c73d7b 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -101,6 +101,7 @@ buildPythonApplication {
     pytest
     ruff
     ty
+    vde2
   ];
 
   checkPhase = ''
diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
index 232749da7544..2dc1df4da28b 100644
--- a/nixos/lib/test-driver/src/test_driver/vlan.py
+++ b/nixos/lib/test-driver/src/test_driver/vlan.py
@@ -3,8 +3,10 @@ import fcntl
 import io
 import os
 import select
+import socket
 import subprocess
 import threading
+import time
 import typing
 from pathlib import Path
 
@@ -147,11 +149,39 @@ class VLan:
             daemon=True,
         )
         self._plug_stdout_thread.start()
+        self._wait_for_tap(timeout=dt.timedelta(seconds=30))
 
         assert (self.socket_dir / "ctl").exists(), "cannot start vde_switch"
 
         self.logger.debug(f"running vlan (pid {self.pid}; ctl {self.socket_dir})")
 
+    def _tap_exists(self) -> bool:
+        try:
+            socket.if_nametoindex(self.tap_name)
+        except OSError:
+            return False
+        return True
+
+    def _wait_for_tap(self, timeout: dt.timedelta) -> None:
+        """
+        Await the TAP device, within `timeout`.
+        """
+        deadline = time.monotonic() + timeout.total_seconds()
+        while not self._tap_exists():
+            if (code := self.plug_process.poll()) is not None:
+                self.logger.warning(
+                    f"vde_plug2tap[{self.nr}] stopped with exit code {code}: "
+                    f"containers on VLAN {self.nr} cannot reach the VMs"
+                )
+                return
+            if time.monotonic() > deadline:
+                self.logger.warning(
+                    f"vde_plug2tap[{self.nr}] made no {self.tap_name} in {timeout}: "
+                    f"containers on VLAN {self.nr} cannot reach the VMs"
+                )
+                return
+            time.sleep(0.01)
+
     def stop(self) -> None:
         self.logger.debug(f"kill vlan (pid {self.pid})")
         assert self.process.stdin is not None
diff --git a/nixos/lib/test-driver/src/tests/test_vlan.py b/nixos/lib/test-driver/src/tests/test_vlan.py
new file mode 100644
index 000000000000..057bcd91384c
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/test_vlan.py
@@ -0,0 +1,57 @@
+import os
+import stat
+from collections.abc import Iterator
+from pathlib import Path
+from unittest.mock import Mock
+
+import pytest
+
+from test_driver.logger import AbstractLogger
+from test_driver.vlan import VLan
+
+
+@pytest.fixture
+def fake_plug(
+    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
+) -> Iterator[tuple[Path, Path]]:
+    """
+    Return an empty `vde_plug2tap` script in `PATH`, and a TAP marker file,
+    once the VLAN's TAP device exists.
+    """
+    bin_dir = tmp_path / "bin"
+    bin_dir.mkdir()
+    script = bin_dir / "vde_plug2tap"
+    marker = tmp_path / "tap"
+    monkeypatch.setenv("PATH", str(bin_dir), prepend=os.pathsep)
+    monkeypatch.setattr(VLan, "_tap_exists", lambda self: marker.exists())
+    yield script, marker
+
+
+def write_script(script: Path, body: str) -> None:
+    script.write_text(f"#!/bin/sh\n{body}\n")
+    script.chmod(script.stat().st_mode | stat.S_IXUSR)
+
+
+def test_waits_for_tap(tmp_path: Path, fake_plug: tuple[Path, Path]) -> None:
+    script, marker = fake_plug
+    write_script(script, f"sleep 0.5; touch {marker}; exec sleep 60")
+    logger = Mock(spec=AbstractLogger)
+    vlan = VLan(1, tmp_path, logger)
+    try:
+        assert marker.exists()
+        logger.warning.assert_not_called()
+    finally:
+        vlan.stop()
+
+
+def test_plug_stops(tmp_path: Path, fake_plug: tuple[Path, Path]) -> None:
+    script, marker = fake_plug
+    write_script(script, "exit 3")
+    logger = Mock(spec=AbstractLogger)
+    vlan = VLan(1, tmp_path, logger)
+    try:
+        assert not marker.exists()
+        logger.warning.assert_called_once()
+        assert "exit code 3" in logger.warning.call_args.args[0]
+    finally:
+        vlan.stop()
