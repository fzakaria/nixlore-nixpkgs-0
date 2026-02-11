From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Wed, 11 Feb 2026 09:04:33 +0000
Message-ID: <481370.c3883147312@nixpkgs.nixlore.dev>
In-Reply-To: <481370@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#issuecomment-3883147312
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to "fix" the test setup with the following change:

```diff
--- i/tests/helper.py
+++ w/tests/helper.py
@@ -16,6 +16,7 @@
 from typing import Any, Literal, Optional, cast

 import beetsplug
+import beetsplug.filetote

 from beets import config, library, plugins, util
 from beets.importer import ImportSession
@@ -356,12 +359,15 @@

         root = Path(__file__).resolve().parents[1]

-        # Always load local Filetote
-        filetote_path = os.path.abspath(os.path.join(root, "beetsplug", "filetote.py"))
-        filetote_class = _import_local_plugin(
-            filetote_path, "FiletotePlugin", "beetsplug.filetote"
-        )
-        plugin_class_list.append(filetote_class)
+        config["pluginpath"] = [str(os.path.join(root, "beetsplug"))]
+
+        # # Always load local Filetote
+        # filetote_path = os.path.abspath(os.path.join(root, "beetsplug", "filetote.py"))
+        # filetote_class = _import_local_plugin(
+            # filetote_path, "FiletotePlugin", "beetsplug.filetote"
+        # )
+        # plugin_class_list.append(filetote_class)
+        plugin_class_list.append(beetsplug.filetote.FiletotePlugin)

         stub_map = {
             "audible": ("tests/stubs/audible.py", "Audible"),
@@ -383,6 +389,7 @@
                 raise AssertionError(f"Attempt to load unknown plugin: {other_plugin}")

         plugins._classes = set(plugin_class_list)
+        plugins._instances = []
         config["plugins"] = plugin_list

         load_plugins_sig = inspect.signature(plugins.load_plugins)
```

With this change, all tests pass.
However, I have no idea whatsoever what the original test setup is meant to achieve, or why it breaks.
