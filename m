From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: use monotonic time
Date: Tue, 27 Oct 2026 13:50:55 +0000
Message-ID: <579659.patch.f5a1a04baf4e@nixpkgs.nixlore.dev>
In-Reply-To: <579659@nixpkgs.nixlore.dev>
References: <579659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579659/commits/f5a1a04baf4e5e5e9c844e62c9888ae745c9cad1
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/lib/test-driver/src/test_driver/__init__.py         | 4 ++--
 nixos/lib/test-driver/src/test_driver/logger.py           | 8 ++++----
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 568ac5758d05..bd41883f81ee 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -190,7 +190,7 @@ def main() -> None:
                 history_filename=history_path,
             )
         else:
-            tic = time.time()
+            tic = time.monotonic()
             driver.run_tests()
-            toc = time.time()
+            toc = time.monotonic()
             logger.info(f"test script finished in {(toc - tic):.2f}s")
diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index 7b786b351417..44de08bb8541 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -263,9 +263,9 @@ class TerminalLogger(AbstractLogger):
             )
         )
 
-        tic = time.time()
+        tic = time.monotonic()
         yield
-        toc = time.time()
+        toc = time.monotonic()
         self.log(f"(finished: {message}, in {toc - tic:.2f} seconds)", attributes)
 
     def debug(self, *args, **kwargs) -> None:
@@ -392,11 +392,11 @@ class XMLLogger(AbstractLogger):
         self.xml.characters(message)
         self.xml.endElement("head")
 
-        tic = time.time()
+        tic = time.monotonic()
         self.drain_log_queue()
         yield
         self.drain_log_queue()
-        toc = time.time()
+        toc = time.monotonic()
         self.log(f"(finished: {message}, in {toc - tic:.2f} seconds)")
 
         self.xml.endElement("nest")
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index ffc7c7517165..7fb3bacfd966 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1159,7 +1159,7 @@ class QemuMachine(BaseMachine):
 
             assert self.shell
 
-            tic = time.time()
+            tic = time.monotonic()
 
             for _ in range(10):
                 if shell_ready(timeout=dt.timedelta(seconds=30)):
@@ -1180,7 +1180,7 @@ class QemuMachine(BaseMachine):
                 if b"Spawning backdoor root shell..." in chunk:
                     break
 
-            toc = time.time()
+            toc = time.monotonic()
 
             self.log("connected to guest root shell")
             self.log(f"(connecting took {toc - tic:.2f} seconds)")
