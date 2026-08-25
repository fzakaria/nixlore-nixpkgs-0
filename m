From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/test-driver: terminate QMP event waits on timeout and disconnect
Date: Tue, 25 Aug 2026 03:54:39 +0000
Message-ID: <556301.patch.a0a53d36ef2a@nixpkgs.nixlore.dev>
In-Reply-To: <556301@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301/commits/a0a53d36ef2afe03c7b463fe6c4b2cd175183513
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol medium
---
 .../src/test_driver/machine/qmp.py            | 31 ++++++++++------
 .../test-driver/src/tests/machine/test_qmp.py | 35 +++++++++++++++++--
 2 files changed, 54 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/qmp.py b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
index 2ed9af1ca5e3..65934b6f4cb5 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/qmp.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
@@ -4,6 +4,7 @@ import logging
 import os
 import selectors
 import socket
+import time
 from collections.abc import Iterator
 from pathlib import Path
 from queue import Queue
@@ -78,17 +79,19 @@ class QMPSession:
             if self.read_pending_messages():
                 continue
 
-            with selectors.DefaultSelector() as selector:
-                selector.register(self.sock, selectors.EVENT_READ)
-                selector.select()
-
-            if self.sock.recv(1, socket.MSG_PEEK) == b"":
-                raise ConnectionError(
-                    "QMP connection closed while waiting for a response"
-                )
+            self._wait_for_socket_data()
 
         return self.results.get()
 
+    def _wait_for_socket_data(self, timeout: float | None = None) -> None:
+        with selectors.DefaultSelector() as selector:
+            selector.register(self.sock, selectors.EVENT_READ)
+            if not selector.select(timeout):
+                raise TimeoutError
+
+        if self.sock.recv(1, socket.MSG_PEEK) == b"":
+            raise ConnectionError("QMP connection closed while waiting for data")
+
     def read_pending_messages(self) -> bool:
         line = self.reader.readline()
         if not line:
@@ -110,10 +113,18 @@ class QMPSession:
     def wait_for_event(
         self, timeout: dt.timedelta = dt.timedelta(seconds=10)
     ) -> dict[str, Any]:
+        deadline = time.monotonic() + timeout.total_seconds()
         while self.pending_events.empty():
-            self.read_pending_messages()
+            if self.read_pending_messages():
+                continue
+
+            remaining = deadline - time.monotonic()
+            if remaining <= 0:
+                raise TimeoutError
+
+            self._wait_for_socket_data(remaining)
 
-        return self.pending_events.get(timeout=timeout.total_seconds())
+        return self.pending_events.get_nowait()
 
     def events(
         self, timeout: dt.timedelta = dt.timedelta(seconds=10)
diff --git a/nixos/lib/test-driver/src/tests/machine/test_qmp.py b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
index d1ecb548a9dd..ca5f6f429a8a 100644
--- a/nixos/lib/test-driver/src/tests/machine/test_qmp.py
+++ b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
@@ -1,3 +1,4 @@
+import datetime as dt
 import json
 import socket
 import threading
@@ -117,7 +118,7 @@ def test_reports_connection_closed_before_greeting() -> None:
     try:
         with pytest.raises(
             ConnectionError,
-            match="QMP connection closed while waiting for a response",
+            match="QMP connection closed",
         ):
             QMPSession(client_sock)
     finally:
@@ -139,10 +140,40 @@ def test_reports_connection_closed_while_waiting_for_result(
 
     with pytest.raises(
         ConnectionError,
-        match="QMP connection closed while waiting for a response",
+        match="QMP connection closed",
     ):
         session.send("query-status")
 
     thread.join(timeout=THREAD_TIMEOUT)
     assert not thread.is_alive()
     assert requests.get_nowait() == {"execute": "query-status"}
+
+
+def test_reports_connection_closed_while_waiting_for_event(
+    qmp_session: tuple[QMPSession, QMPServer],
+) -> None:
+    session, server = qmp_session
+    errors: Queue[BaseException] = Queue()
+
+    def wait_for_event() -> None:
+        try:
+            session.wait_for_event()
+        except BaseException as error:
+            errors.put(error)
+
+    server.close()
+    thread = threading.Thread(target=wait_for_event, daemon=True)
+    thread.start()
+    thread.join(timeout=THREAD_TIMEOUT)
+
+    assert not thread.is_alive(), "wait_for_event did not detect the disconnect"
+    assert isinstance(errors.get_nowait(), ConnectionError)
+
+
+def test_waiting_for_event_times_out(
+    qmp_session: tuple[QMPSession, QMPServer],
+) -> None:
+    session, _ = qmp_session
+
+    with pytest.raises(TimeoutError):
+        session.wait_for_event(dt.timedelta(milliseconds=10))
