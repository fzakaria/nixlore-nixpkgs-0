From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: restore blocking connections on macOS
Date: Wed, 11 Nov 2026 23:41:00 +0000
Message-ID: <586970.patch.a05bd0ff2704@nixpkgs.nixlore.dev>
In-Reply-To: <586970@nixpkgs.nixlore.dev>
References: <586970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586970/commits/a05bd0ff27048139e9bc41965778824d33701876
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS, accepted sockets inherit the nonblocking flag from the
listener, causing the driver to fail when reading a response:

BlockingIOError: [Errno 35] Resource temporarily unavailable

Fixes: f65c491441 ("lib/test-driver: port to selectors")
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 15f870526810..eb7d665ca602 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1576,6 +1576,9 @@ class QemuMachine(BaseMachine):
                 readable = sel.select(1)
                 if readable:
                     conn, _ = sock.accept()
+                    # Blocking mode is platform-dependent: macOS inherits nonblocking mode.
+                    # https://docs.python.org/3/library/socket.html#timeouts-and-the-accept-method
+                    conn.setblocking(True)
                     return conn
                 rc = self.process.poll()
                 if rc is not None:
