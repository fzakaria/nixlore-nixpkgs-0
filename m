From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test-driver: detect QMP disconnects while waiting for responses
Date: Tue, 25 Aug 2026 03:54:38 +0000
Message-ID: <556301.patch.e7d82d5b8db3@nixpkgs.nixlore.dev>
In-Reply-To: <556301@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301/commits/e7d82d5b8db3fedc3327e0a2842033212dfc7a94
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol medium
---
 .../src/test_driver/machine/qmp.py            | 20 ++++++++--
 .../test-driver/src/tests/machine/test_qmp.py | 38 +++++++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/qmp.py b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
index 999589c4571b..2ed9af1ca5e3 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/qmp.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
@@ -2,6 +2,7 @@ import datetime as dt
 import json
 import logging
 import os
+import selectors
 import socket
 from collections.abc import Iterator
 from pathlib import Path
@@ -74,13 +75,24 @@ class QMPSession:
     def _wait_for_new_result(self) -> dict[str, str]:
         assert self.results.empty(), "Results set is not empty, missed results!"
         while self.results.empty():
-            self.read_pending_messages()
+            if self.read_pending_messages():
+                continue
+
+            with selectors.DefaultSelector() as selector:
+                selector.register(self.sock, selectors.EVENT_READ)
+                selector.select()
+
+            if self.sock.recv(1, socket.MSG_PEEK) == b"":
+                raise ConnectionError(
+                    "QMP connection closed while waiting for a response"
+                )
+
         return self.results.get()
 
-    def read_pending_messages(self) -> None:
+    def read_pending_messages(self) -> bool:
         line = self.reader.readline()
         if not line:
-            return
+            return False
         evt_or_result = json.loads(line)
         logger.debug(f"Received a message: {evt_or_result}")
 
@@ -93,6 +105,8 @@ class QMPSession:
         else:
             raise QMPAPIError(evt_or_result)
 
+        return True
+
     def wait_for_event(
         self, timeout: dt.timedelta = dt.timedelta(seconds=10)
     ) -> dict[str, Any]:
diff --git a/nixos/lib/test-driver/src/tests/machine/test_qmp.py b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
index 472c9fd331f1..d1ecb548a9dd 100644
--- a/nixos/lib/test-driver/src/tests/machine/test_qmp.py
+++ b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
@@ -108,3 +108,41 @@ def test_queues_event_received_before_command_result(
     thread.join(timeout=THREAD_TIMEOUT)
     assert not thread.is_alive()
     assert list(session.events()) == [event]
+
+
+def test_reports_connection_closed_before_greeting() -> None:
+    client_sock, server_sock = socket.socketpair()
+    server_sock.close()
+
+    try:
+        with pytest.raises(
+            ConnectionError,
+            match="QMP connection closed while waiting for a response",
+        ):
+            QMPSession(client_sock)
+    finally:
+        client_sock.close()
+
+
+def test_reports_connection_closed_while_waiting_for_result(
+    qmp_session: tuple[QMPSession, QMPServer],
+) -> None:
+    session, server = qmp_session
+    requests: Queue[dict[str, Any]] = Queue()
+
+    def disconnect() -> None:
+        requests.put(server.receive())
+        server.close()
+
+    thread = threading.Thread(target=disconnect)
+    thread.start()
+
+    with pytest.raises(
+        ConnectionError,
+        match="QMP connection closed while waiting for a response",
+    ):
+        session.send("query-status")
+
+    thread.join(timeout=THREAD_TIMEOUT)
+    assert not thread.is_alive()
+    assert requests.get_nowait() == {"execute": "query-status"}
