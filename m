From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] nixos/test-driver: dim log timer
Date: Thu, 29 Oct 2026 06:09:04 +0000
Message-ID: <580394.patch.045ca2d4ec27@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/045ca2d4ec27d274db4d6451628f14e6bbe5769f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 509e09e6 we have a prefix like `[2.00s]` that shows the elapsed
seconds of a test for each log-message.

While it's arguably useful information, for me it's noise that I only
care about in some specific cases which is why I'd prefer to have this
dimmed as all the serial output.
---
 nixos/lib/test-driver/src/test_driver/logger.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index 64cb7e512a34..ea2d241deaab 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -242,7 +242,7 @@ class TerminalLogger(AbstractLogger):
         elapsed = time.monotonic() - self._start_time
         if "machine" in attributes:
             message = f"{attributes['machine']}: {message}"
-        return f"[{elapsed:.2f}s] {message}"
+        return Style.DIM + f"[{elapsed:.2f}s]" + Style.RESET_ALL + f" {message}"  # ty: ignore[unsupported-operator]
 
     @staticmethod
     def _eprint(*args: object, **kwargs: Any) -> None:
