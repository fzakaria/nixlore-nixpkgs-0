From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: make `dump_tty_contents` dump directly to logger
Date: Wed, 12 Aug 2026 09:29:03 +0000
Message-ID: <551804.patch.f2a5fcdab631@nixpkgs.nixlore.dev>
In-Reply-To: <551804@nixpkgs.nixlore.dev>
References: <551804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551804/commits/f2a5fcdab631f39bab161b6deff4713282f90d62
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fold /dev/vcs<n>` might not work correctly in some cases, so instead we
reuse `get_tty_text` implementation and send the output directly to the
logger, as not to reinject the tty contents back into the machine.
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 775ca4da6c70..bb198a15c8fe 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -972,7 +972,7 @@ class QemuMachine(BaseMachine):
 
     def dump_tty_contents(self, tty: str) -> None:
         """Debugging: Dump the contents of the TTY<n>"""
-        self.execute(f"fold -w 80 /dev/vcs{tty} | systemd-cat")
+        self.log(self.get_tty_text(tty))
 
     def _execute(
         self,
