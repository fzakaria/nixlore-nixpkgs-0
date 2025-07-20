From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers/scripts/remove-old-aliases: detect and avoid more complex cases
Date: Sun, 20 Jul 2025 21:08:24 +0000
Message-ID: <427017.patch.66737dcdb4b3@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017/commits/66737dcdb4b3ba0d526151e4083f28478022fb8e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/remove-old-aliases.py | 31 ++++++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
index 3c5f8edc50ad..fcef5c58a631 100755
--- a/maintainers/scripts/remove-old-aliases.py
+++ b/maintainers/scripts/remove-old-aliases.py
@@ -42,11 +42,12 @@ def process_args() -> argparse.Namespace:
 
 def get_date_lists(
     txt: list[str], cutoffdate: datetimedate, only_throws: bool
-) -> tuple[list[str], list[str], list[str]]:
+) -> tuple[list[str], list[str], list[str], list[str]]:
     """get a list of lines in which the date is older than $cutoffdate"""
     date_older_list: list[str] = []
     date_older_throw_list: list[str] = []
     date_sep_line_list: list[str] = []
+    date_too_complex_list: list[str] = []
 
     for lineno, line in enumerate(txt, start=1):
         line = line.rstrip()
@@ -70,11 +71,17 @@ def get_date_lists(
             continue
 
         if "=" not in line:
-            date_sep_line_list.append(f"{lineno} {line}")
+            date_sep_line_list.append(f"{lineno:>5} {line}")
         # 'if' lines could be complicated
         elif "if " in line and "if =" not in line:
-            print(f"RESOLVE MANUALLY {line}")
-        elif "throw" in line:
+            date_too_complex_list.append(f"{lineno:>5} {line}")
+        elif "= with " in line:
+            date_too_complex_list.append(f"{lineno:>5} {line}")
+        elif "lib.warnOnInstantiate" in line:
+            date_too_complex_list.append(f"{lineno:>5} {line}")
+        elif '"' in line:
+            date_too_complex_list.append(f"{lineno:>5} {line}")
+        elif " = throw" in line:
             date_older_throw_list.append(line)
         elif not only_throws:
             date_older_list.append(line)
@@ -82,6 +89,7 @@ def get_date_lists(
     return (
         date_older_list,
         date_sep_line_list,
+        date_too_complex_list,
         date_older_throw_list,
     )
 
@@ -180,10 +188,14 @@ def main() -> None:
     date_older_list: list[str] = []
     date_sep_line_list: list[str] = []
     date_older_throw_list: list[str] = []
+    date_too_complex_list: list[str] = []
 
-    date_older_list, date_sep_line_list, date_older_throw_list = get_date_lists(
-        txt, cutoffdate, only_throws
-    )
+    (
+        date_older_list,
+        date_sep_line_list,
+        date_too_complex_list,
+        date_older_throw_list,
+    ) = get_date_lists(txt, cutoffdate, only_throws)
 
     converted_to_throw: list[tuple[str, str]] = []
     if date_older_list:
@@ -197,6 +209,11 @@ def main() -> None:
         for l_n in date_older_throw_list:
             print(l_n)
 
+    if date_too_complex_list:
+        print(" Too complex, resolve manually. ".center(100, "-"))
+        for l_n in date_too_complex_list:
+            print(l_n)
+
     if date_sep_line_list:
         print(" On separate line, resolve manually. ".center(100, "-"))
         for l_n in date_sep_line_list:
