From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/test-driver: show X11 readiness errors in nspawn
Date: Sat, 24 Oct 2026 22:18:17 +0000
Message-ID: <578540.patch.138418318d8a@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540/commits/138418318d8a9fe40d4119bd2b58f90580c5c630
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 96dfabcca6e7..6d0963b28459 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1737,7 +1737,7 @@ class NspawnMachine(BaseMachine):
         _warn_if_numeric_duration(timeout, "wait_for_x")
 
         def check_x(_last_try: bool) -> bool:
-            status, _ = self.execute("xwininfo -root >/dev/null 2>&1")
+            status, _ = self.execute("xwininfo -root >/dev/null")
             return status == 0
 
         with self.nested("waiting for the X11 server"):
