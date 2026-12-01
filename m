From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libtmux: 0.62.0 -> 0.70.0
Date: Tue, 01 Dec 2026 17:10:37 +0000
Message-ID: <596184.patch.374ddb4bac8c@nixpkgs.nixlore.dev>
In-Reply-To: <596184@nixpkgs.nixlore.dev>
References: <596184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596184/commits/374ddb4bac8c3b5838aab9713df3267649b8a5d7
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tmux-python/libtmux/blob/v0.70.0/CHANGES

Remove the four tmux 3.8 backport patches. Upstream release 0.63.0
includes the tmux 3.8 fixes (tmux-python/libtmux#825).

The test test_new_window_reuses_stable_target starts "/bin/cat". The
build sandbox does not have /bin/cat, thus the window closes and the
test fails. Use "cat" from PATH.

Disable tests/test_docs_capabilities.py. This test needs sphinx and the
docs extension, which are not in the build inputs.

Assisted-by: Claude Code (claude-opus-5-5)
---
 ..._mode_stdout_preserves_non_ascii_out.patch |  37 ----
 ...002-Hooks-fix-Decode-tmux-3.8-events.patch | 134 ------------
 ...-Popup-test-Attach-a-terminal-client.patch | 191 ------------------
 ...cs-fix-Explain-floating-pane-borders.patch | 108 ----------
 .../python-modules/libtmux/default.nix        |  18 +-
 5 files changed, 8 insertions(+), 480 deletions(-)
 delete mode 100644 pkgs/development/python-modules/libtmux/0001-fix-test_control_mode_stdout_preserves_non_ascii_out.patch
 delete mode 100644 pkgs/development/python-modules/libtmux/0002-Hooks-fix-Decode-tmux-3.8-events.patch
 delete mode 100644 pkgs/development/python-modules/libtmux/0003-Popup-test-Attach-a-terminal-client.patch
 delete mode 100644 pkgs/development/python-modules/libtmux/0004-Docs-fix-Explain-floating-pane-borders.patch

diff --git a/pkgs/development/python-modules/libtmux/0001-fix-test_control_mode_stdout_preserves_non_ascii_out.patch b/pkgs/development/python-modules/libtmux/0001-fix-test_control_mode_stdout_preserves_non_ascii_out.patch
deleted file mode 100644
index 5573ebeff86f..000000000000
--- a/pkgs/development/python-modules/libtmux/0001-fix-test_control_mode_stdout_preserves_non_ascii_out.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 8e12cc39f60012b6abb3a097f97950fe2c061386 Mon Sep 17 00:00:00 2001
-From: Michael Daniels <mdaniels5757@gmail.com>
-Date: Sun, 24 May 2026 10:09:00 -0400
-Subject: [PATCH] fix test_control_mode_stdout_preserves_non_ascii_output in
- nix sandbox
-
-The select() call times out when in the nix sandbox for unknown reasons,
-even though the fd is ready.
----
- tests/test_control_mode.py | 4 ----
- 1 file changed, 4 deletions(-)
-
-diff --git a/tests/test_control_mode.py b/tests/test_control_mode.py
-index f72f6846..1a564e78 100644
---- a/tests/test_control_mode.py
-+++ b/tests/test_control_mode.py
-@@ -4,7 +4,6 @@ from __future__ import annotations
- 
- import locale
- import os
--import select
- import sys
- import typing as t
- 
-@@ -87,9 +86,6 @@ def test_control_mode_stdout_preserves_non_ascii_output(
-             )
- 
-             for _ in range(20):
--                ready, _, _ = select.select([ctl.stdout], [], [], 1)
--                assert ready, "timed out waiting for control-mode output"
--
-                 line = ctl.stdout.readline()
-                 if FORMAT_SEPARATOR in line:
-                     break
--- 
-2.51.2
-
diff --git a/pkgs/development/python-modules/libtmux/0002-Hooks-fix-Decode-tmux-3.8-events.patch b/pkgs/development/python-modules/libtmux/0002-Hooks-fix-Decode-tmux-3.8-events.patch
deleted file mode 100644
index 40b15a0a042f..000000000000
--- a/pkgs/development/python-modules/libtmux/0002-Hooks-fix-Decode-tmux-3.8-events.patch
+++ /dev/null
@@ -1,134 +0,0 @@
-From 64871802a2a6af055d8d960d43faabc8f8796dd3 Mon Sep 17 00:00:00 2001
-From: Tony Narlock <tony@git-pull.com>
-Date: Sun, 13 Sep 2026 09:10:45 -0500
-Subject: [PATCH] Hooks(fix): Decode tmux 3.8 events
-
-why: New tmux hooks made complete show-hooks output fail typed decoding.
-
-what:
-- Append 22 typed sparse hook fields with documented event meanings
-- Exercise new hooks against tmux 3.8 through set/show/unset cycles
-- Verify removed after-queue rejects setting on 3.8
-
-Upstream: https://github.com/tmux-python/libtmux/pull/758/commits/64871802a2a6af055d8d960d43faabc8f8796dd3
----
- src/libtmux/_internal/constants.py | 23 ++++++++++++++++
- tests/test_hooks.py                | 43 ++++++++++++++++++++++++++++--
- 2 files changed, 64 insertions(+), 2 deletions(-)
-
-diff --git a/src/libtmux/_internal/constants.py b/src/libtmux/_internal/constants.py
-index a0b7981..f7d7f54 100644
---- a/src/libtmux/_internal/constants.py
-+++ b/src/libtmux/_internal/constants.py
-@@ -559,6 +559,29 @@ class Hooks(
-     # Runs when a command fails (tmux 3.5+)
-     command_error: SparseArray[str] = field(default_factory=SparseArray)
- 
-+    after_swap_window: SparseArray[str] = field(default_factory=SparseArray)
-+    client_closed: SparseArray[str] = field(default_factory=SparseArray)
-+    client_created: SparseArray[str] = field(default_factory=SparseArray)
-+    marked_pane_changed: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_activity: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_bell: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_command_finished: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_command_started: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_created: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_mode_entered: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_mode_exited: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_moved: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_prompt_closed: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_prompt_opened: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_resized: SparseArray[str] = field(default_factory=SparseArray)
-+    pane_shell_prompt: SparseArray[str] = field(default_factory=SparseArray)
-+    session_added_to_group: SparseArray[str] = field(default_factory=SparseArray)
-+    session_removed_from_group: SparseArray[str] = field(default_factory=SparseArray)
-+    window_closed: SparseArray[str] = field(default_factory=SparseArray)
-+    window_created: SparseArray[str] = field(default_factory=SparseArray)
-+    window_unzoomed: SparseArray[str] = field(default_factory=SparseArray)
-+    window_zoomed: SparseArray[str] = field(default_factory=SparseArray)
-+
-     @classmethod
-     def from_stdout(cls, value: list[str]) -> Hooks:
-         """Parse raw tmux hook output into a Hooks instance.
-diff --git a/tests/test_hooks.py b/tests/test_hooks.py
-index 4e03f0a..77e4d7e 100644
---- a/tests/test_hooks.py
-+++ b/tests/test_hooks.py
-@@ -6,6 +6,7 @@ import typing as t
- 
- import pytest
- 
-+from libtmux import exc
- from libtmux._internal.constants import Hooks
- from libtmux._internal.sparse_array import SparseArray
- from libtmux.common import has_gte_version
-@@ -315,6 +316,7 @@ class HookTestCase(t.NamedTuple):
-     hook: str  # tmux hook name (hyphenated)
-     min_version: str = "3.0"  # Minimum tmux version required
-     xfail_reason: str | None = None  # Mark as expected failure with reason
-+    removed_version: str | None = None
- 
- 
- # --- Alert Hooks ---
-@@ -381,7 +383,7 @@ AFTER_HOOKS: list[HookTestCase] = [
-     HookTestCase("after_new_window", "after-new-window"),
-     HookTestCase("after_paste_buffer", "after-paste-buffer"),
-     HookTestCase("after_pipe_pane", "after-pipe-pane"),
--    HookTestCase("after_queue", "after-queue"),
-+    HookTestCase("after_queue", "after-queue", removed_version="3.8"),
-     HookTestCase("after_refresh_client", "after-refresh-client"),
-     HookTestCase("after_rename_session", "after-rename-session"),
-     HookTestCase("after_rename_window", "after-rename-window"),
-@@ -416,7 +418,39 @@ NEW_HOOKS: list[HookTestCase] = [
- 
- # Combine all hook test cases
- ALL_HOOK_TEST_CASES: list[HookTestCase] = (
--    ALERT_HOOKS + CLIENT_HOOKS + SESSION_HOOKS + WINDOW_HOOKS + PANE_HOOKS + AFTER_HOOKS
-+    ALERT_HOOKS
-+    + CLIENT_HOOKS
-+    + SESSION_HOOKS
-+    + WINDOW_HOOKS
-+    + PANE_HOOKS
-+    + AFTER_HOOKS
-+    + [
-+        HookTestCase(name.replace("-", "_"), name, "3.8")
-+        for name in (
-+            "after-swap-window",
-+            "client-closed",
-+            "client-created",
-+            "marked-pane-changed",
-+            "pane-activity",
-+            "pane-bell",
-+            "pane-command-finished",
-+            "pane-command-started",
-+            "pane-created",
-+            "pane-mode-entered",
-+            "pane-mode-exited",
-+            "pane-moved",
-+            "pane-prompt-closed",
-+            "pane-prompt-opened",
-+            "pane-resized",
-+            "pane-shell-prompt",
-+            "session-added-to-group",
-+            "session-removed-from-group",
-+            "window-closed",
-+            "window-created",
-+            "window-unzoomed",
-+            "window-zoomed",
-+        )
-+    ]
- )
- 
- 
-@@ -451,6 +485,11 @@ def test_hook_set_show_unset_cycle(server: Server, test_case: HookTestCase) -> N
- 
-     hook_cmd = "display-message 'test hook fired'"
- 
-+    if test_case.removed_version and has_gte_version(test_case.removed_version):
-+        with pytest.raises(exc.InvalidOption, match="invalid option"):
-+            session.set_hook(f"{test_case.hook}[0]", hook_cmd)
-+        return
-+
-     # Test set_hook (using session-level hook which works on all tmux versions)
-     session.set_hook(f"{test_case.hook}[0]", hook_cmd)
- 
diff --git a/pkgs/development/python-modules/libtmux/0003-Popup-test-Attach-a-terminal-client.patch b/pkgs/development/python-modules/libtmux/0003-Popup-test-Attach-a-terminal-client.patch
deleted file mode 100644
index 378ab9f086ca..000000000000
--- a/pkgs/development/python-modules/libtmux/0003-Popup-test-Attach-a-terminal-client.patch
+++ /dev/null
@@ -1,191 +0,0 @@
-From 2466d5ec8b8e185c71839196aaac8cf59133ff75 Mon Sep 17 00:00:00 2001
-From: Tony Narlock <tony@git-pull.com>
-Date: Sun, 13 Sep 2026 10:33:12 -0500
-Subject: [PATCH] Popup(test): Attach a terminal client
-
-why: Control clients do not execute popup commands on tmux master.
-
-what:
-- Exercise popup flags and completion through a real terminal client
-- Bound process cleanup and close PTYs on setup or wait failure
-- State the control-client limitation in its module documentation
-
-Upstream: https://github.com/tmux-python/libtmux/pull/758/commits/2466d5ec8b8e185c71839196aaac8cf59133ff75
----
- src/libtmux/_internal/control_mode.py |  4 +-
- tests/test_pane.py                    | 97 +++++++++++++++++++++------
- 2 files changed, 80 insertions(+), 21 deletions(-)
-
-diff --git a/src/libtmux/_internal/control_mode.py b/src/libtmux/_internal/control_mode.py
-index 6c1d230..1d73271 100644
---- a/src/libtmux/_internal/control_mode.py
-+++ b/src/libtmux/_internal/control_mode.py
-@@ -1,8 +1,8 @@
- """Control-mode client context manager for tmux testing.
- 
- Provides a context manager that spawns a ``tmux -C attach-session``
--subprocess, creating a real tmux client that satisfies commands
--requiring an attached client (e.g. ``display-popup``, ``detach-client``).
-+subprocess, creating a real tmux client for commands such as
-+``detach-client``. Popups require a terminal client to run their commands.
- """
- 
- from __future__ import annotations
-diff --git a/tests/test_pane.py b/tests/test_pane.py
-index 416032c..4865203 100644
---- a/tests/test_pane.py
-+++ b/tests/test_pane.py
-@@ -2,9 +2,17 @@
- 
- from __future__ import annotations
- 
-+import contextlib
-+import fcntl
- import logging
-+import os
- import pathlib
-+import select
- import shutil
-+import struct
-+import subprocess
-+import termios
-+import threading
- import typing as t
- 
- import pytest
-@@ -1082,6 +1090,65 @@ DISPLAY_POPUP_CASES: list[DisplayPopupCase] = [
- ]
- 
- 
-+@pytest.fixture
-+def terminal_client(server: Server, session: Session) -> t.Iterator[str]:
-+    """Attach a terminal client for popup execution."""
-+    socket_path = server.cmd("display-message", "-p", "#{socket_path}").stdout[0]
-+    with contextlib.ExitStack() as cleanup:
-+        master, slave = os.openpty()
-+        cleanup.callback(os.close, master)
-+        cleanup.callback(os.close, slave)
-+        stop = threading.Event()
-+        client: subprocess.Popen[bytes] | None = None
-+
-+        def drain() -> None:
-+            while not stop.is_set():
-+                if select.select([master], [], [], 0.1)[0]:
-+                    try:
-+                        if not os.read(master, 65536):
-+                            return
-+                    except OSError:
-+                        return
-+
-+        try:
-+            fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", 30, 100, 0, 0))
-+            client = subprocess.Popen(
-+                [
-+                    server.tmux_bin or "tmux",
-+                    "-S",
-+                    socket_path,
-+                    "attach-session",
-+                    "-t",
-+                    str(session.session_id),
-+                ],
-+                stdin=slave,
-+                stdout=slave,
-+                stderr=slave,
-+                env={**os.environ, "TERM": "xterm-256color"},
-+                start_new_session=True,
-+            )
-+            reader = threading.Thread(target=drain, daemon=True)
-+            reader.start()
-+            cleanup.callback(reader.join, timeout=1)
-+            cleanup.callback(stop.set)
-+            client_name = os.ttyname(slave)
-+
-+            def attached() -> bool:
-+                clients = server.cmd("list-clients", "-F", "#{client_name}").stdout
-+                return client_name in clients
-+
-+            retry_until(attached, 3, raises=True)
-+            yield client_name
-+        finally:
-+            if client is not None:
-+                client.terminate()
-+                try:
-+                    client.wait(timeout=3)
-+                except subprocess.TimeoutExpired:
-+                    client.kill()
-+                    client.wait(timeout=3)
-+
-+
- @pytest.mark.parametrize(
-     list(DisplayPopupCase._fields),
-     DISPLAY_POPUP_CASES,
-@@ -1091,7 +1158,7 @@ def test_display_popup_flags(
-     test_id: str,
-     kwargs: dict[str, t.Any],
-     min_tmux_version: str | None,
--    control_mode: t.Callable[..., t.Any],
-+    terminal_client: str,
-     session: Session,
-     tmp_path: pathlib.Path,
- ) -> None:
-@@ -1110,14 +1177,13 @@ def test_display_popup_flags(
- 
-     call_kwargs = {"command": f"touch {marker}", "close_on_exit": True, **kwargs}
- 
--    with control_mode():
--        pane.display_popup(**call_kwargs)
-+    pane.display_popup(**call_kwargs)
- 
-     retry_until(lambda: marker.exists(), 3, raises=True)
- 
- 
- def test_display_popup_close_on_success(
--    control_mode: t.Callable[..., t.Any],
-+    terminal_client: str,
-     session: Session,
-     tmp_path: pathlib.Path,
- ) -> None:
-@@ -1126,8 +1192,7 @@ def test_display_popup_close_on_success(
-     pane = session.active_window.active_pane
-     assert pane is not None
- 
--    with control_mode():
--        pane.display_popup(command=f"touch {marker}", close_on_success=True)
-+    pane.display_popup(command=f"touch {marker}", close_on_success=True)
- 
-     retry_until(lambda: marker.exists(), 3, raises=True)
- 
-@@ -1157,26 +1222,20 @@ def test_display_popup_close_existing(
- 
- 
- def test_display_popup_target_client(
--    control_mode: t.Callable[..., t.Any],
-+    terminal_client: str,
-     session: Session,
-     tmp_path: pathlib.Path,
- ) -> None:
--    """Test Pane.display_popup(target_client=...) emits ``-c <client>``.
--
--    ``-c`` has been on ``display-popup`` since tmux 3.2a, so no version
--    guard is needed. The popup itself is invisible without a TTY-backed
--    client; this is a smoke test for the flag-passing path.
--    """
-+    """Run the popup command on the specified terminal client."""
-     pane = session.active_window.active_pane
-     assert pane is not None
-     marker = tmp_path / "popup_target_client.marker"
- 
--    with control_mode() as ctl:
--        pane.display_popup(
--            command=f"touch {marker}",
--            close_on_exit=True,
--            target_client=ctl.client_name,
--        )
-+    pane.display_popup(
-+        command=f"touch {marker}",
-+        close_on_exit=True,
-+        target_client=terminal_client,
-+    )
- 
-     retry_until(lambda: marker.exists(), 3, raises=True)
- 
diff --git a/pkgs/development/python-modules/libtmux/0004-Docs-fix-Explain-floating-pane-borders.patch b/pkgs/development/python-modules/libtmux/0004-Docs-fix-Explain-floating-pane-borders.patch
deleted file mode 100644
index f99e2dea5b61..000000000000
--- a/pkgs/development/python-modules/libtmux/0004-Docs-fix-Explain-floating-pane-borders.patch
+++ /dev/null
@@ -1,108 +0,0 @@
-From d0c70364993b9f25d35707cd43b78b64294a7293 Mon Sep 17 00:00:00 2001
-From: Tony Narlock <tony@git-pull.com>
-Date: Sun, 13 Sep 2026 09:10:45 -0500
-Subject: [PATCH] Docs(fix): Explain floating pane borders
-
-why: tmux 3.8 measures floating geometry including borders, while pane
-formats report the content area.
-
-what:
-- Describe size and position semantics in both creation methods
-- Show exact content placement with borders disabled
-- Verify default-border size and coordinates across tmux versions
-
-Upstream: https://github.com/tmux-python/libtmux/pull/758/commits/d0c70364993b9f25d35707cd43b78b64294a7293
----
- docs/topics/floating_panes.md | 10 ++++++++--
- src/libtmux/pane.py           |  4 ++++
- src/libtmux/window.py         |  4 ++++
- tests/test_pane.py            |  7 +++++--
- 4 files changed, 21 insertions(+), 4 deletions(-)
-
-diff --git a/docs/topics/floating_panes.md b/docs/topics/floating_panes.md
-index 7aa96a6..8a5c312 100644
---- a/docs/topics/floating_panes.md
-+++ b/docs/topics/floating_panes.md
-@@ -47,14 +47,20 @@ which is `"1"` when it floats:
- 
- You set the pane's **size** with `width` and `height` (tmux's `-x` / `-y`), and
- its **position** with `x` and `y` — cells measured from the top-left of the
--window (tmux's `-X` / `-Y`). tmux reports the placement back through the
-+window (tmux's `-X` / `-Y`). On tmux 3.8+, these values include the border:
-+an 80-by-15 pane with a border has 78-by-13 content cells. tmux 3.7 uses
-+content dimensions directly. tmux reports the content position through the
- {attr}`pane_x <libtmux.Pane.pane_x>` /
--{attr}`pane_y <libtmux.Pane.pane_y>` fields:
-+{attr}`pane_y <libtmux.Pane.pane_y>` fields, one cell inside a border on
-+tmux 3.8+. Disable borders when the requested position should match those
-+fields exactly:
- 
- ```python
- >>> from libtmux.common import has_gte_version
- 
- >>> if has_gte_version("3.7"):
-+...     if has_gte_version("3.8"):
-+...         _ = window.set_option("pane-border-lines", "none")
- ...     placed = window.new_pane(width=20, height=5, x=2, y=1, shell="sleep 30")
- ...     position = (placed.pane_x, placed.pane_y)
- ... else:
-diff --git a/src/libtmux/pane.py b/src/libtmux/pane.py
-index 5641d0d..3dae5c6 100644
---- a/src/libtmux/pane.py
-+++ b/src/libtmux/pane.py
-@@ -1452,12 +1452,16 @@ class Pane(
-             Environment variables for the new pane (``-e`` flag).
-         width : int, optional
-             Width of the floating pane in cells (``-x`` flag).
-+            Includes the border on tmux 3.8+; ``pane_width`` reports content cells.
-         height : int, optional
-             Height of the floating pane in cells (``-y`` flag).
-+            Includes the border on tmux 3.8+; ``pane_height`` reports content cells.
-         x : int, optional
-             X position of the floating pane in cells (``-X`` flag).
-+            Places the outer border on tmux 3.8+; ``pane_x`` reports content position.
-         y : int, optional
-             Y position of the floating pane in cells (``-Y`` flag).
-+            Places the outer border on tmux 3.8+; ``pane_y`` reports content position.
-         zoom : bool, optional
-             Zoom the pane (``-Z`` flag).
-         empty : bool, optional
-diff --git a/src/libtmux/window.py b/src/libtmux/window.py
-index 8a7980d..cae37e7 100644
---- a/src/libtmux/window.py
-+++ b/src/libtmux/window.py
-@@ -636,12 +636,16 @@ class Window(
-             Environment variables for the new pane (``-e``).
-         width : int, optional
-             Width in cells (``-x``).
-+            Includes borders on tmux 3.8+.
-         height : int, optional
-             Height in cells (``-y``).
-+            Includes borders on tmux 3.8+.
-         x : int, optional
-             X position in cells (``-X``).
-+            Places the outer border on tmux 3.8+.
-         y : int, optional
-             Y position in cells (``-Y``).
-+            Places the outer border on tmux 3.8+.
-         zoom : bool, optional
-             Zoom the pane (``-Z``).
-         empty : bool, optional
-diff --git a/tests/test_pane.py b/tests/test_pane.py
-index 4865203..3ccf901 100644
---- a/tests/test_pane.py
-+++ b/tests/test_pane.py
-@@ -1871,8 +1871,11 @@ def test_new_pane_floating(session: Session) -> None:
-     if has_gte_version("3.7"):
-         floating = pane.new_pane(width=80, height=15, x=5, y=3, shell="sleep 30")
-         assert floating.pane_floating_flag == "1"
--        assert floating.pane_width == "80"
--        assert floating.pane_height == "15"
-+        border = 1 if has_gte_version("3.8") else 0
-+        assert floating.pane_width == str(80 - 2 * border)
-+        assert floating.pane_height == str(15 - 2 * border)
-+        assert floating.pane_x == str(5 + border)
-+        assert floating.pane_y == str(3 + border)
-     else:
-         with pytest.raises(exc.LibTmuxException, match=r"new_pane .*requires tmux 3.7"):
-             pane.new_pane(width=40, height=10)
diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
index ce508169b249..c25eeb670aef 100644
--- a/pkgs/development/python-modules/libtmux/default.nix
+++ b/pkgs/development/python-modules/libtmux/default.nix
@@ -14,26 +14,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libtmux";
-  version = "0.62.0";
+  version = "0.70.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tmux-python";
     repo = "libtmux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JeYQjmyLTLUbDwO6zm2UQfftAubsgrQ9qXrRyaBAsyQ=";
+    hash = "sha256-ogJ5ssBL0xU7GX+sw03L1i2DwDGJWaBrAVHz3iuNFCw=";
   };
 
-  patches = [
-    ./0001-fix-test_control_mode_stdout_preserves_non_ascii_out.patch
-    ./0002-Hooks-fix-Decode-tmux-3.8-events.patch
-    ./0003-Popup-test-Attach-a-terminal-client.patch
-    ./0004-Docs-fix-Explain-floating-pane-borders.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"--doctest-docutils-modules",' ""
+    substituteInPlace tests/test_session.py \
+      --replace-fail '"exec /bin/cat"' '"exec cat"'
   '';
 
   build-system = [ hatchling ];
@@ -49,7 +44,10 @@ buildPythonPackage (finalAttrs: {
 
   enabledTestPaths = [ "tests" ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test/test_retry.py" ];
+  disabledTestPaths = [
+    "tests/test_docs_capabilities.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test/test_retry.py" ];
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # basename for sleep is coreutils, not sleep
     "test_break_pane_no_name_uses_natural_name"
