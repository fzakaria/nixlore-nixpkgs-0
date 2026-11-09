From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: keep accepted sockets blocking on darwin
Date: Mon, 09 Nov 2026 10:49:29 +0000
Message-ID: <585379.patch.32bf16fb1f99@nixpkgs.nixlore.dev>
In-Reply-To: <585379@nixpkgs.nixlore.dev>
References: <585379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585379/commits/32bf16fb1f99eb291ee0944da183d3c020dfaf8a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 15f870526810..7925161c8a63 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1576,6 +1576,8 @@ class QemuMachine(BaseMachine):
                 readable = sel.select(1)
                 if readable:
                     conn, _ = sock.accept()
+                    # accept() inherits O_NONBLOCK on darwin
+                    conn.setblocking(True)
                     return conn
                 rc = self.process.poll()
                 if rc is not None:
