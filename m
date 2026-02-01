From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: fix fold option to fix build
Date: Sun, 01 Feb 2026 13:01:58 +0000
Message-ID: <485927.patch.80313668dc0d@nixpkgs.nixlore.dev>
In-Reply-To: <485927@nixpkgs.nixlore.dev>
References: <485927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485927/commits/80313668dc0d5e7d6206db8dbde763b3f0f0a521
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fold command after the update to coreutils 9.8 defaults to using
multi-byte characters, which break the format of tty dumps.
This adds an option to use bytes.

This fixes the build failure of nixosTests.gnupg
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 3dc4f1f8d171..29d000e253c0 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -842,7 +842,7 @@ class QemuMachine(BaseMachine):
         Get the output printed to a given TTY.
         """
         status, output = self.execute(
-            f"fold -w$(stty -F /dev/tty{tty} size | awk '{{print $2}}') /dev/vcs{tty}"
+            f"fold -b -w$(stty -F /dev/tty{tty} size | awk '{{print $2}}') /dev/vcs{tty}"
         )
         return output
 
@@ -866,7 +866,7 @@ class QemuMachine(BaseMachine):
 
     def dump_tty_contents(self, tty: str) -> None:
         """Debugging: Dump the contents of the TTY<n>"""
-        self.execute(f"fold -w 80 /dev/vcs{tty} | systemd-cat")
+        self.execute(f"fold -b -w 80 /dev/vcs{tty} | systemd-cat")
 
     def _execute(
         self,
