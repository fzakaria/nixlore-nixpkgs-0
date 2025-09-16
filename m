From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Crash on closed socket during `connect()`
Date: Tue, 16 Sep 2025 18:39:55 +0000
Message-ID: <443539.patch.90e7c6f90c39@nixpkgs.nixlore.dev>
In-Reply-To: <443539@nixpkgs.nixlore.dev>
References: <443539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443539/commits/90e7c6f90c3999302219b246b9de4be5714d63f8
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a VM crashes during `connect()`, e.g. because of `panic_on_fail`
during initrd, we would spin on the closed socket forever. We should
rasie an exception instead.
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 8115a5967a2d..b1678de52912 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -819,9 +819,8 @@ class Machine:
 
             while True:
                 chunk = self.shell.recv(1024)
-                # No need to print empty strings, it means we are waiting.
                 if len(chunk) == 0:
-                    continue
+                    raise RuntimeError("Shell disconnected")
                 self.log(f"Guest shell says: {chunk!r}")
                 # NOTE: for this to work, nothing must be printed after this line!
                 if b"Spawning backdoor root shell..." in chunk:
