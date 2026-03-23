From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos-rebuild-ng: use sys.excepthook() to print CalledProcessError exceptions
Date: Mon, 23 Mar 2026 08:08:59 +0000
Message-ID: <502472.patch.795c5b847000@nixpkgs.nixlore.dev>
In-Reply-To: <502472@nixpkgs.nixlore.dev>
References: <502472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502472/commits/795c5b84700065c657e05ae5161da95c7a094d31
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will give a better error output (e.g., colorized).

(cherry picked from commit 206c619d347d741bb531ca46b0341509cb21b96e)
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py  | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index ce7108175f0c..c65f84560cea 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -351,7 +351,7 @@ def main() -> None:
     try:
         execute(sys.argv)
     except CalledProcessError as ex:
-        _handle_called_process_error(ex)
+        sys.exit(_handle_called_process_error(ex))
     except (Exception, KeyboardInterrupt) as ex:
         if logger.isEnabledFor(logging.DEBUG):
             raise
@@ -359,11 +359,9 @@ def main() -> None:
             sys.exit(str(ex))
 
 
-def _handle_called_process_error(ex: CalledProcessError) -> None:
+def _handle_called_process_error(ex: CalledProcessError) -> int:
     if logger.isEnabledFor(logging.DEBUG):
-        import traceback
-
-        traceback.print_exception(ex)
+        sys.excepthook(*sys.exc_info())
     else:
         import shlex
 
@@ -384,4 +382,4 @@ def _handle_called_process_error(ex: CalledProcessError) -> None:
         print(str(ex), file=sys.stderr)
 
     # Exit with the error code of the process that failed
-    sys.exit(ex.returncode)
+    return ex.returncode
