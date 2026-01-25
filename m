From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] auto-patchelf: introduce Logger.debug function
Date: Sun, 25 Jan 2026 19:51:30 +0000
Message-ID: <483740.patch.45a5479dc18b@nixpkgs.nixlore.dev>
In-Reply-To: <483740@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740/commits/45a5479dc18bf27c1662158d9a7f5d2c32355328
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used when printing a simple string only in the case of
non-structured logging is desired.
---
 .../au/auto-patchelf/source/auto-patchelf.py  | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index 358e0a1fad2a..87081048343b 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -285,6 +285,11 @@ class Logger:
     def __init__(self, structured: bool = False):
         self.structured = structured
 
+    def debug(self, message: str):
+        """Output a debug log message (text), only if not in structured mode."""
+        if not self.structured:
+            print(message)
+
     def log(self, event: Event) -> None:
         """Output an event immediately. In structured mode, output JSON. In human-readable mode, output human-readable text."""
         if self.structured:
@@ -342,8 +347,7 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
                 check=True)
         rpath += runtime_deps
 
-    if not logger.structured:
-        print(f"searching for dependencies of {path}")
+    logger.debug(f"searching for dependencies of {path}")
     dependencies = []
     # Be sure to get the output of all missing dependencies instead of
     # failing at the first one, because it's more useful when working
@@ -455,18 +459,15 @@ def auto_patchelf(
     missing = [dep for dep in dependencies if not dep.found]
 
     # Print a summary of the missing dependencies at the end
-    if not logger.structured:
-        print(f"auto-patchelf: {len(missing)} dependencies could not be satisfied")
+    logger.debug(f"auto-patchelf: {len(missing)} dependencies could not be satisfied")
     failure = False
     for dep in missing:
         for pattern in ignore_missing:
             if fnmatch(dep.name.name, pattern):
-                if not logger.structured:
-                    print(f"warn: auto-patchelf ignoring missing {dep.name} wanted by {dep.file}")
+                logger.debug(f"warn: auto-patchelf ignoring missing {dep.name} wanted by {dep.file}")
                 break
         else:
-            if not logger.structured:
-                print(f"error: auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
+            logger.debug(f"error: auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
             failure = True
 
     if failure:
@@ -563,11 +564,8 @@ def main() -> None:
 
     args = parser.parse_args()
     logger = Logger(structured=args.structured_logs)
-    if not logger.structured:
-        print("automatically fixing dependencies for ELF files")
-
-    if not logger.structured:
-        pprint.pprint(vars(args))
+    logger.debug("automatically fixing dependencies for ELF files")
+    logger.debug(pprint.pformat(vars(args)))
 
     auto_patchelf(
         logger,
