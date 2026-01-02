From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] nixos/test-driver: Switch retry() to use monotonic timer
Date: Fri, 02 Jan 2026 15:13:42 +0000
Message-ID: <476256.patch.4f821ebf9918@nixpkgs.nixlore.dev>
In-Reply-To: <476256@nixpkgs.nixlore.dev>
References: <476256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476256/commits/4f821ebf99181730f19a66801ed32e144c5898ac
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #470809
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 71e14a87eb36..9f9a2fde94be 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -97,15 +97,16 @@ def retry(fn: Callable, timeout: int = 900) -> None:
     """Call the given function repeatedly, with 1 second intervals,
     until it returns True or a timeout is reached.
     """
+    deadline = time.monotonic() + timeout
 
-    for _ in range(timeout):
+    while deadline > time.monotonic():
         if fn(False):
             return
         time.sleep(1)
 
     if not fn(True):
         raise RequestedAssertionFailed(
-            f"action timed out after {timeout} tries with one-second pause in-between"
+            f"action timed out after {timeout} seconds with one-second pause in-between"
         )
 
 
