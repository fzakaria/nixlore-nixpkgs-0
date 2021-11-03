From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts: add add-test-version.py
Date: Wed, 03 Nov 2021 18:05:30 +0000
Message-ID: <144503.patch.efa9f5655de2@nixpkgs.nixlore.dev>
In-Reply-To: <144503@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503/commits/efa9f5655de242e47051601732555101a173d584
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/add-test-version.py | 106 ++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100755 maintainers/scripts/add-test-version.py

diff --git a/maintainers/scripts/add-test-version.py b/maintainers/scripts/add-test-version.py
new file mode 100755
index 000000000000..74d3c804cdff
--- /dev/null
+++ b/maintainers/scripts/add-test-version.py
@@ -0,0 +1,106 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 bash nixpkgs-fmt nixfmt
+
+import subprocess
+import json
+import shlex
+import multiprocessing
+from pathlib import Path
+from collections import defaultdict
+import re
+
+# Nix expression to get all packages and their files
+GET_PACKAGES_WITH_FILE = """
+with import ./. { allowAliases = false; };
+lib.mapAttrs (pname: value:
+  let val = builtins.tryEval (value.meta.position or null);
+  in if val.success && val.value != null then val.value else null) pkgs
+"""
+
+
+def get_packages():
+    COMMAND = [
+        *shlex.split("nix-instantiate --eval --strict --json -E"),
+        GET_PACKAGES_WITH_FILE,
+    ]
+    nix_output = subprocess.check_output(COMMAND)
+    out = json.loads(nix_output)
+    for pname, path in out.items():
+        if path is None:
+            continue
+        path, lineNo = path.rsplit(":", 1)
+        path = Path(path)
+        yield pname, path
+
+
+def get_unique_files():
+    files = defaultdict(list)
+    for p, f in get_packages():
+        files[f].append(p)
+    for f, p in files.items():
+        if len(p) == 1:
+            (p,) = p
+        else:
+            continue
+        yield p, f
+
+
+def get_formatter(path):
+    for formatter in ["nixpkgs-fmt", "nixfmt"]:
+        try:
+            subprocess.check_call([formatter, "--check", path])
+        except subprocess.CalledProcessError:
+            continue
+
+        # pass formatter here to work around some loop weirdness in python.
+        return lambda path, formatter=formatter: subprocess.check_call(
+            [formatter, path]
+        )
+
+    raise Exception("No formatter determined")
+
+
+def try_add_test(pname, path):
+    print(pname, path)
+    old_content = content = path.read_text()
+    if content.count("meta =") != 1:
+        return
+    try:
+        formatter = get_formatter(path)
+    except Exception:
+        return
+
+    content = re.sub(
+        r"{(.*?)(, *)?}:",
+        lambda m: f"{{{m[1]}, {pname}, testVersion}}:",
+        content,
+        flags=re.MULTILINE | re.DOTALL,
+    )
+    if content == old_content:
+        return
+    content = content.replace(
+        "meta =",
+        f"passthru.tests.version = testVersion {{ package = {pname}; }};\n\nmeta =",
+    )
+    path.write_text(content)
+
+    try:
+        formatter(path)
+        subprocess.check_call(
+            shlex.split(
+                f"timeout 120 nix-build . -A {pname}.tests.version --arg config '{{ allowAliases = false; }}'"
+            )
+        )
+    except subprocess.CalledProcessError:
+        path.write_text(old_content)
+
+
+def main():
+    with multiprocessing.Pool() as pool:
+        pool.starmap(try_add_test, get_unique_files())
+
+    get_packages()  # make sure the outputs still cleanly list
+
+
+if __name__ == "__main__":
+    main()
