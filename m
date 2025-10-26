From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 18:09:05 +0000
Message-ID: <427017.c3448741727@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3448741727
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further fixes:
```diff
diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
index 9d224229be..e2124e4306 100755
--- a/maintainers/scripts/remove-old-aliases.py
+++ b/maintainers/scripts/remove-old-aliases.py
@@ -116,7 +116,7 @@
 
 def convert(lines: list[str], convert_to: str) -> list[tuple[str, str]]:
     """convert a list of lines to either "throws" or "warnings"."""
-    converted_lines = []
+    converted_lines = {}
     for line in lines.copy():
         indent: str = " " * (len(line) - len(line.lstrip()))
 
@@ -179,7 +179,7 @@
         try:
             new_line = converted_lines[line]
             if new_line is not None:
-                text_to_write.append(f"{newline}\n")
+                text_to_write.append(f"{new_line}\n")
         except KeyError:
             text_to_write.append(f"{line}\n")
         if text_to_append:
@@ -250,7 +250,7 @@
             print(l_n)
 
     if date_older_warning_list and "warnings" in args.operate_on:
-        converted_lines.update(convert(date_older_list, "throws"))
+        converted_lines.update(convert(date_older_warning_list, "throws"))
         print(" Will be converted to throws. ".center(100, "-"))
         for l_n in date_older_warning_list:
             print(l_n)
```

With this it seems to work pretty well, but it will produce e.g.

```nix
  brasero-original = throw "'brasero-original' has been renamed to/replaced by 'lib.warnOnInstantiate'"; # Converted to throw 2025-10-26
```

when turning warnings into `throw`s.
