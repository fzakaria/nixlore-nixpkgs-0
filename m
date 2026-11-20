From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: retry from 0.1 s, doubling up to 1 s
Date: Fri, 20 Nov 2026 21:38:33 +0000
Message-ID: <591014.patch.1335393938c8@nixpkgs.nixlore.dev>
In-Reply-To: <591014@nixpkgs.nixlore.dev>
References: <591014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591014/commits/1335393938c8662a91de50cd6526a2196a608732
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lowers the test driver's initial retry, saving some time on average.
This adds up, as it is used in `wait_for_{unit,open_port,file,closed_port}` and
`wait_until_{succeeds,fails}`.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 54e35c7ecf38..2d3274465841 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -210,8 +210,8 @@ def retry(
     timeout_seconds: int | dt.timedelta | None = None,
     timeout: dt.timedelta | None = None,
 ) -> None:
-    """Call the given function repeatedly, with a one second interval between
-    retries, until it returns True or a timeout is reached.
+    """Call the given function until it returns True or a timeout is reached,
+    at intervals doubling from 0.1 second to one second between retries.
 
     Note that the timeout shown will include the time of the last attempted run.
 
@@ -236,10 +236,12 @@ def retry(
     def elapsed() -> dt.timedelta:
         return dt.timedelta(seconds=time.monotonic() - start_time)
 
+    delay = 0.1
     while elapsed() < timeout:
         if fn(False):
             return
-        time.sleep(1)
+        time.sleep(delay)
+        delay = min(delay * 2, 1.0)
 
     if not fn(True):
         raise RequestedAssertionFailed(
