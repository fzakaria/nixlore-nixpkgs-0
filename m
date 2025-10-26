From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 17:52:20 +0000
Message-ID: <427017.c3448730737@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3448730737
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--only` is broken; the following diff should fix it:

```diff
diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
index 5db821768f..9d224229be 100755
--- a/maintainers/scripts/remove-old-aliases.py
+++ b/maintainers/scripts/remove-old-aliases.py
@@ -154,14 +154,14 @@
                 f" renamed to/replaced by '{replacement}'\";"
                 f" # Converted to throw {datetime.today().strftime('%Y-%m-%d')}"
             )
-            converted_lines.append((line, converted))
+            converted_lines[line] = converted
         elif convert_to == "warnings":
             converted = (
                 f"{indent}{alias} = lib.warnOnInstantiate \"'{alias_unquoted}' has been"
                 f" renamed to/replaced by '{replacement}'\" {replacement};"
                 f" # Converted to warning {datetime.today().strftime('%Y-%m-%d')}"
             )
-            converted_lines.append((line, converted))
+            converted_lines[line] = converted
         else:
             raise ValueError("'convert_to' must be either 'throws' or 'warnings'")
 
@@ -170,23 +170,18 @@
 
 def generate_text_to_write(
     txt: list[str],
-    date_older_list: list[str],
-    converted_to_throw: list[tuple[str, str]],
-    date_older_throw_list: list[str],
-    converted_to_warning: list[tuple[str, str]],
-    date_older_warning_list: list[str],
+    converted_lines: dict[str, str],
 ) -> list[str]:
     """generate a list of text to be written to the aliasfile"""
     text_to_write: list[str] = []
-    combined_lists = date_older_list + date_older_throw_list + date_older_warning_list
     for line in txt:
         text_to_append: str = ""
-        for tupl in (converted_to_throw + converted_to_warning):
-            if line == tupl[0]:
-                text_to_append = f"{tupl[1]}\n"
-                break
-        if line not in combined_lists:
-            text_to_append = f"{line}\n"
+        try:
+            new_line = converted_lines[line]
+            if new_line is not None:
+                text_to_write.append(f"{newline}\n")
+        except KeyError:
+            text_to_write.append(f"{line}\n")
         if text_to_append:
             text_to_write.append(text_to_append)
 
@@ -246,16 +241,16 @@
         date_older_warning_list,
     ) = get_date_lists(txt, cutoffdate)
 
-    converted_to_warning: list[tuple[str, str]] = []
-    converted_to_throw: list[tuple[str, str]] = []
+    converted_lines: dict[str, str] = {}
+
     if date_older_list and "aliases" in args.operate_on:
-        converted_to_warning = convert(date_older_list, "warnings")
+        converted_lines.update(convert(date_older_list, "warnings"))
         print(" Will be converted to warnings. ".center(100, "-"))
         for l_n in date_older_list:
             print(l_n)
 
     if date_older_warning_list and "warnings" in args.operate_on:
-        converted_to_throw = convert(date_older_list, "throws")
+        converted_lines.update(convert(date_older_list, "throws"))
         print(" Will be converted to throws. ".center(100, "-"))
         for l_n in date_older_warning_list:
             print(l_n)
@@ -263,6 +258,7 @@
     if date_older_throw_list and "throws" in args.operate_on:
         print(" Will be removed. ".center(100, "-"))
         for l_n in date_older_throw_list:
+            converted_lines[l_n] = None
             print(l_n)
 
     if date_too_complex_list:
@@ -276,14 +272,7 @@
             print(l_n)
 
     if not args.dry_run:
-        text_to_write = generate_text_to_write(
-            txt,
-            date_older_list,
-            converted_to_throw,
-            date_older_throw_list,
-            converted_to_warning,
-            date_older_warning_list,
-        )
+        text_to_write = generate_text_to_write(txt, converted_lines)
         write_file(aliasfile, text_to_write)
 
 
```
