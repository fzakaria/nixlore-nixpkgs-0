From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] nixos-test-driver: add timestamps to TerminalLogger
Date: Fri, 30 Oct 2026 12:59:14 +0000
Message-ID: <580971.patch.509e09e6540d@nixpkgs.nixlore.dev>
In-Reply-To: <580971@nixpkgs.nixlore.dev>
References: <580971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580971/commits/509e09e6540d2d6abf88cf836da178569ecea1ce
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/lib/test-driver/src/test_driver/logger.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index 7b786b351417..09a9b3a0c244 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -234,13 +234,15 @@ class CompositeLogger(AbstractLogger):
 
 class TerminalLogger(AbstractLogger):
     def __init__(self) -> None:
+        self._start_time = time.monotonic()
         self._print_serial_logs = True
         self._log_level = LogLevel.INFO
 
     def maybe_prefix(self, message: str, attributes: dict[str, str]) -> str:
+        elapsed = time.monotonic() - self._start_time
         if "machine" in attributes:
-            return f"{attributes['machine']}: {message}"
-        return message
+            message = f"{attributes['machine']}: {message}"
+        return f"[{elapsed:.2f}s] {message}"
 
     @staticmethod
     def _eprint(*args: object, **kwargs: Any) -> None:
