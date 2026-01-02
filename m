From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] nixos/test-driver: Show elapsed time in assertion
Date: Fri, 02 Jan 2026 15:13:43 +0000
Message-ID: <476256.patch.b566fbfc58c0@nixpkgs.nixlore.dev>
In-Reply-To: <476256@nixpkgs.nixlore.dev>
References: <476256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476256/commits/b566fbfc58c0522cc6253c150934b7bb116726a4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py |  2 +-
 .../src/test_driver/machine/__init__.py         | 17 +++++++++++------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 361bb1c2a93d..c4f268404cbc 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -344,7 +344,7 @@ class Driver:
                     return ret
 
                 with driver.logger.nested(f"waiting for {self.condition.description}"):
-                    retry(condition, timeout=timeout)
+                    retry(condition, timeout_seconds=timeout)
 
         if fun_ is None:
             return Poll
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 9f9a2fde94be..5d216a5d7c7a 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -93,20 +93,25 @@ def make_command(args: list) -> str:
     return " ".join(map(shlex.quote, (map(str, args))))
 
 
-def retry(fn: Callable, timeout: int = 900) -> None:
-    """Call the given function repeatedly, with 1 second intervals,
-    until it returns True or a timeout is reached.
+def retry(fn: Callable, timeout_seconds: int = 900) -> None:
+    """Call the given function repeatedly, with a one second interval between
+    retries, until it returns True or a timeout is reached.
+
+    Note that the timeout shown will include the time of the last attempted run.
     """
-    deadline = time.monotonic() + timeout
+    start_time = time.monotonic()
 
-    while deadline > time.monotonic():
+    while time.monotonic() - start_time < timeout_seconds:
         if fn(False):
             return
         time.sleep(1)
 
+    elapsed = time.monotonic() - start_time
+
     if not fn(True):
         raise RequestedAssertionFailed(
-            f"action timed out after {timeout} seconds with one-second pause in-between"
+            f"action timed out after {elapsed:.2f} seconds "
+            f"(timeout={timeout_seconds})"
         )
 
 
