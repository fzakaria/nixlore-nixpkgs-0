From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: import ptpython only in interactive mode
Date: Fri, 20 Nov 2026 21:38:03 +0000
Message-ID: <591012.patch.e00bf75decbc@nixpkgs.nixlore.dev>
In-Reply-To: <591012@nixpkgs.nixlore.dev>
References: <591012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591012/commits/e00bf75decbc39a8124105b57f4ef932d3c10fcf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move test driver imports used only in `--interactive` to import only then.
Saves about 0.2s per test run.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/lib/test-driver/src/test_driver/__init__.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index b96eb1862639..05efe5ad3abd 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -5,8 +5,6 @@ import time
 import warnings
 from pathlib import Path
 
-import ptpython.ipython
-import ptpython.repl
 from colorama import Fore, Style
 
 from test_driver.debug import Debug, DebugAbstract, DebugNop
@@ -183,6 +181,9 @@ def main() -> None:
         if driver.config.enable_ssh_backdoor:
             driver.dump_machine_ssh()
         if args.interactive:
+            import ptpython.ipython
+            import ptpython.repl
+
             history_dir = os.getcwd()
             history_path = os.path.join(history_dir, ".nixos-test-history")
             ptpython.repl.enable_deprecation_warnings()
