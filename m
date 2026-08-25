From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/test-driver: add QMP unit tests
Date: Tue, 25 Aug 2026 03:54:37 +0000
Message-ID: <556301.patch.4ba57686818d@nixpkgs.nixlore.dev>
In-Reply-To: <556301@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301/commits/4ba57686818d83298c6dd3d3a463d0fde988a843
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol medium
---
 nixos/lib/test-driver/default.nix             |   4 +-
 .../test-driver/src/tests/machine/test_qmp.py | 110 ++++++++++++++++++
 2 files changed, 112 insertions(+), 2 deletions(-)
 create mode 100644 nixos/lib/test-driver/src/tests/machine/test_qmp.py

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index fdb946e28dc5..d8167e2e4990 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -87,8 +87,8 @@ buildPythonApplication {
   ];
 
   checkPhase = ''
-    echo -e "\x1b[32m## run doctests\x1b[0m"
-    pytest --doctest-modules -p no:cacheprovider test_driver
+    echo -e "\x1b[32m## run tests\x1b[0m"
+    pytest --doctest-modules -p no:cacheprovider test_driver tests
     echo -e "\x1b[32m## run ty\x1b[0m"
     # Installation adds the driver to PYTHONPATH; keep ty imports in the source tree.
     PYTHONPATH=".:$PYTHONPATH" ty check --error-on-warning test_driver extract-docstrings.py
diff --git a/nixos/lib/test-driver/src/tests/machine/test_qmp.py b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
new file mode 100644
index 000000000000..472c9fd331f1
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
@@ -0,0 +1,110 @@
+import json
+import socket
+import threading
+from collections.abc import Iterator
+from queue import Queue
+from typing import Any
+
+import pytest
+
+from test_driver.machine.qmp import QMPSession
+
+THREAD_TIMEOUT = 10
+
+QMP_GREETING = {
+    "QMP": {
+        "version": {
+            "qemu": {"major": 11, "minor": 1, "micro": 0},
+            "package": "",
+        },
+        "capabilities": [],
+    }
+}
+
+
+class QMPServer:
+    def __init__(self, sock: socket.socket) -> None:
+        self.sock = sock
+        self.reader = sock.makefile("r")
+
+    def send(self, message: dict[str, Any]) -> None:
+        self.sock.sendall(f"{json.dumps(message)}\n".encode())
+
+    def receive(self) -> dict[str, Any]:
+        return json.loads(self.reader.readline())
+
+    def close(self) -> None:
+        self.reader.close()
+        self.sock.close()
+
+
+def reply(
+    server: QMPServer, responses: list[dict[str, Any]]
+) -> tuple[threading.Thread, Queue[dict[str, Any]]]:
+    requests: Queue[dict[str, Any]] = Queue()
+
+    def respond() -> None:
+        requests.put(server.receive())
+        for response in responses:
+            server.send(response)
+
+    thread = threading.Thread(target=respond)
+    thread.start()
+    return thread, requests
+
+
+@pytest.fixture
+def qmp_session() -> Iterator[tuple[QMPSession, QMPServer]]:
+    client_sock, server_sock = socket.socketpair()
+    server = QMPServer(server_sock)
+    server.send(QMP_GREETING)
+    thread, requests = reply(server, [{"return": {}}])
+    session = QMPSession(client_sock)
+
+    thread.join(timeout=THREAD_TIMEOUT)
+    assert not thread.is_alive()
+    assert requests.get_nowait() == {"execute": "qmp_capabilities"}
+
+    try:
+        yield session, server
+    finally:
+        session.reader.close()
+        session.writer.close()
+        session.close()
+        server.close()
+
+
+@pytest.mark.usefixtures("qmp_session")
+def test_negotiates_qmp_capabilities() -> None:
+    pass
+
+
+def test_sends_command_with_arguments(
+    qmp_session: tuple[QMPSession, QMPServer],
+) -> None:
+    session, server = qmp_session
+    thread, requests = reply(server, [{"return": {"status": "running"}}])
+
+    result = session.send("query-status", {"verbose": "true"})
+
+    thread.join(timeout=THREAD_TIMEOUT)
+    assert not thread.is_alive()
+    assert requests.get_nowait() == {
+        "execute": "query-status",
+        "arguments": {"verbose": "true"},
+    }
+    assert result == {"return": {"status": "running"}}
+
+
+def test_queues_event_received_before_command_result(
+    qmp_session: tuple[QMPSession, QMPServer],
+) -> None:
+    session, server = qmp_session
+    event = {"event": "RESET", "data": {"guest": True}}
+    thread, _ = reply(server, [event, {"return": {}}])
+
+    assert session.send("system_reset") == {"return": {}}
+
+    thread.join(timeout=THREAD_TIMEOUT)
+    assert not thread.is_alive()
+    assert list(session.events()) == [event]
