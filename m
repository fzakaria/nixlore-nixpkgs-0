From: "BenZuckier" <ben@anterior.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: isolate and clean containers with cgroup v2
Date: Tue, 01 Dec 2026 02:05:57 +0000
Message-ID: <595905.patch.235c79f51580@nixpkgs.nixlore.dev>
In-Reply-To: <595905@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905/commits/235c79f515807808042b80563a09c61e4f14f926
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../run-nspawn/src/run_nspawn/__init__.py     | 103 ++++++++++++++++--
 1 file changed, 96 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index bbf4edcc7cb2..528cc0e80d75 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -1,3 +1,4 @@
+import collections.abc
 import contextlib
 import dataclasses
 import fcntl
@@ -7,7 +8,7 @@ import os
 import signal
 import subprocess
 import sys
-import typing
+import time
 from pathlib import Path
 
 logger = logging.getLogger()
@@ -30,8 +31,81 @@ def run_ip(*args: str) -> None:
     )
 
 
+def _get_cgroup(container_name: str) -> Path:
+    for line in Path("/proc/self/cgroup").read_text("utf-8").splitlines():
+        if line.startswith("0::"):
+            rel_path = (
+                line.removeprefix("0::").removesuffix(" (deleted)").strip().lstrip("/")
+            )
+            return (
+                Path("/sys/fs/cgroup")
+                / rel_path
+                / f"nspawn-{Path(container_name).name}"
+            )
+    raise RuntimeError("expected cgroup v2 hierarchy not found in /proc/self/cgroup")
+
+
+def _clean_cgroup(cgroup: Path) -> None:
+    if not cgroup.exists():
+        return
+
+    with contextlib.suppress(OSError):
+        _ = (cgroup / "cgroup.kill").write_text("1", encoding="utf-8")
+
+    # wait for async kill to the cgroup and descendants
+    events_file = cgroup / "cgroup.events"
+    deadline = time.monotonic() + 5
+    while time.monotonic() < deadline:
+        try:
+            if "populated 0" in events_file.read_text("utf-8"):
+                break
+        except FileNotFoundError:
+            return
+        except OSError:
+            pass
+        time.sleep(0.1)
+    else:
+        logger.warning("timed out waiting for processes in %s to exit", cgroup)
+
+    # clean children, since rmdir on the parent will return EBUSY if child
+    # groups exist
+    for root, dirs, _ in cgroup.walk(top_down=False):
+        for d in dirs:
+            with contextlib.suppress(OSError):
+                (root / d).rmdir()
+
+    try:
+        # clean root
+        cgroup.rmdir()
+    except FileNotFoundError:
+        return
+    except OSError as e:
+        logger.warning("failed to delete cgroup %s: %s", cgroup, e)
+
+
+@contextlib.contextmanager
+def mk_cgroup(
+    container_name: str,
+) -> collections.abc.Generator[Path, None, None]:
+    cgroup = _get_cgroup(container_name)
+
+    # A previous crash with leftover cgroups will cause subsequent writes to
+    # fail with EBUSY.  Ensure clean.
+    _clean_cgroup(cgroup)
+    if cgroup.exists():
+        raise RuntimeError(
+            f"cannot initialize container: stale cgroup {cgroup} could not be cleaned"
+        )
+
+    cgroup.mkdir()
+    try:
+        yield cgroup
+    finally:
+        _clean_cgroup(cgroup)
+
+
 @contextlib.contextmanager
-def mk_netns(name: str) -> typing.Generator[Netns, None, None]:
+def mk_netns(name: str) -> collections.abc.Generator[Netns, None, None]:
     logger.info("creating netns %s", name)
     run_ip("netns", "add", name)
     try:
@@ -42,7 +116,7 @@ def mk_netns(name: str) -> typing.Generator[Netns, None, None]:
 
 
 @contextlib.contextmanager
-def vlan_lock(vlan: int) -> typing.Generator[None, None, None]:
+def vlan_lock(vlan: int) -> collections.abc.Generator[None, None, None]:
     lockfile = Path(f"/run/nixos-nspawn/vlan-{vlan}.lock")
     lockfile.parent.mkdir(parents=True, exist_ok=True)
     with lockfile.open("w") as f:
@@ -56,7 +130,7 @@ def vlan_lock(vlan: int) -> typing.Generator[None, None, None]:
 
 
 @contextlib.contextmanager
-def ensure_vlan_bridge(vlan: int) -> typing.Generator[str, None, None]:
+def ensure_vlan_bridge(vlan: int) -> collections.abc.Generator[str, None, None]:
     """
     Ensure a bridge for the given vlan exists, and create one if it does not.
 
@@ -123,7 +197,7 @@ def mk_veth(
     netns: Netns,
     container_intf_name: str,
     vlan: int,
-) -> typing.Generator[None, None, None]:
+) -> collections.abc.Generator[None, None, None]:
     host_intf_name = f"{container_name}-{container_intf_name}"
     # If the names for systemd-nspawn containers are too long,
     # the generated bridge interface names will surpass the
@@ -181,6 +255,7 @@ def run(
 
     with (
         mk_netns(f"nixos-nspawn-{container_name}") as netns,
+        mk_cgroup(container_name) as cgroup,
         contextlib.ExitStack() as stack,
     ):
         for interface in interfaces:
@@ -209,6 +284,12 @@ def run(
                 init,
                 *cmdline,
             ],
+            # N.B. preexec_fn is unsafe when using threads.  Moving the PID
+            # from the parent after Popen introduces a race between nspawn
+            # execution reading the cgroup and writing to cgroup.procs.
+            preexec_fn=lambda: (cgroup / "cgroup.procs").write_text(  # noqa: PLW1509
+                "0", encoding="utf-8"
+            ),
         )
         print(
             f"systemd-nspawn's PID is {cp.pid}",
@@ -218,8 +299,16 @@ def run(
             exit_code = cp.wait()
         finally:
             # If we get interrupted for any reason (most likely a SIGTERM),
-            # be sure to kill our child process.
-            cp.terminate()
+            # be sure to kill our child process, ensuring they are fully
+            # terminated and reaped before cgroup and network interfaces are
+            # cleaned.
+            if cp.poll() is None:
+                cp.terminate()
+                try:
+                    _ = cp.wait(timeout=5)
+                except subprocess.TimeoutExpired:
+                    cp.kill()
+                    _ = cp.wait()
 
             # NixOS creates `/var/empty` with the immutable filesystem attribute [0].
             # This makes it difficult to clean up the machine's root directory
