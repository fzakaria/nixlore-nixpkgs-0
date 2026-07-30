From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvim-treesitter/update.py: source from derivation
Date: Thu, 30 Jul 2026 00:30:03 +0000
Message-ID: <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
In-Reply-To: <547258@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258/commits/b0d904be601aabb580a62c3cb01b7fd3aff01069
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By sourcing directly from the nvim-treesitter derivation, it is ensured
that the data is exactly in-step with the current version of
nvim-treesitter in nixpkgs.
---
 .../plugins/utils/nvim-treesitter/tojson.lua  |  3 -
 .../utils/nvim-treesitter/update-shell.nix    |  8 +--
 .../plugins/utils/nvim-treesitter/update.py   | 66 +++++++------------
 .../editors/vim/plugins/utils/update.py       |  9 ++-
 .../editors/vim/plugins/utils/updater.nix     |  6 +-
 5 files changed, 40 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/tojson.lua

diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/tojson.lua b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/tojson.lua
deleted file mode 100644
index 78730fe8711a..000000000000
--- a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/tojson.lua
+++ /dev/null
@@ -1,3 +0,0 @@
-local data = loadfile()()
-local json = require"json".encode(data)
-io.write(json)
diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix
index c9349396ca32..ae4fbbf28fee 100644
--- a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix
@@ -5,11 +5,6 @@
 with pkgs;
 
 let
-  pythonWithPackages = python3.withPackages (
-    ps: with ps; [
-      requests
-    ]
-  );
   luaWithPackages = luajit.withPackages (
     ps: with ps; [
       json
@@ -20,7 +15,8 @@ in
 mkShell {
   packages = [
     nurl
-    pythonWithPackages
+    python3
     luaWithPackages
   ];
+  env.NVIM_TREESITTER = vimPlugins.nvim-treesitter;
 }
diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
index 7596d6ce8a26..b4ca90cd4af0 100755
--- a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
@@ -8,14 +8,10 @@ import subprocess
 from concurrent.futures import ThreadPoolExecutor
 from pathlib import Path
 
-import requests
-
 log = logging.getLogger("vim-updater")
 
-NVIM_TREESITTER_PARSERS_URL = (
-    "https://raw.githubusercontent.com/nvim-treesitter/nvim-treesitter/refs/heads/main/lua/nvim-treesitter/parsers.lua"
-)
-NVIM_TREESITTER_QUERIES_URL = "https://api.github.com/repos/nvim-treesitter/nvim-treesitter/contents/runtime/queries"
+NVIM_TREESITTER_PARSERS_PATH = "lua/nvim-treesitter/parsers.lua"
+NVIM_TREESITTER_QUERIES_PATH = "runtime/queries"
 
 
 def generate_grammar(lang, parser_info, parsers_map):
@@ -95,25 +91,20 @@ def generate_query(lang: str, parser_info: dict | None, queries_set: set[str]):
     return generated
 
 
-def fetch_pinned_parsers():
-    """Fetch the parser information from the nvim-treesitter repository"""
-    log.info("Fetching parser data from %s", NVIM_TREESITTER_PARSERS_URL)
-
-    headers = {}
-    github_token = os.environ.get("GITHUB_TOKEN")
-    if github_token:
-        log.info("Using GITHUB_TOKEN for authentication")
-        headers["Authorization"] = f"token {github_token}"
-    else:
-        log.warning("No GITHUB_TOKEN found. GitHub API requests may be rate-limited.")
+def fetch_pinned_parsers(plugin_path):
+    """Fetch the parser information from vimPlugins.nvim-treesitter"""
+    parsers_path = plugin_path / NVIM_TREESITTER_PARSERS_PATH
+    log.info("Obtaining parser data from %s", parsers_path)
 
-    response = requests.get(NVIM_TREESITTER_PARSERS_URL, headers=headers, timeout=30)
-    response.raise_for_status()
-    lua_path = Path(__file__).parent / "tojson.lua"
+    lua_script = f"""\
+local data = dofile"{parsers_path}"
+local json = require"json".encode(data)
+io.write(json)
+"""
     lua_output = subprocess.check_output(
-        ["luajit", lua_path],
+        ["luajit", "-"],
         text=True,
-        input=response.text,
+        input=lua_script,
     )
     data = json.loads(lua_output)
 
@@ -121,21 +112,13 @@ def fetch_pinned_parsers():
     return data
 
 
-def fetch_available_queries():
-    """Fetch list of languages that have queries in nvim-treesitter repo"""
-    log.info("Fetching available queries from %s", NVIM_TREESITTER_QUERIES_URL)
-
-    headers = {}
-    github_token = os.environ.get("GITHUB_TOKEN")
-    if github_token:
-        headers["Authorization"] = f"token {github_token}"
-
-    response = requests.get(NVIM_TREESITTER_QUERIES_URL, headers=headers, timeout=30)
-    response.raise_for_status()
-    data = response.json()
+def fetch_available_queries(plugin_path):
+    """Fetch list of languages that have queries in vimPlugins.nvim-treesitter"""
+    queries_path = plugin_path / NVIM_TREESITTER_QUERIES_PATH
+    log.info("Obtaining available queries from %s", queries_path)
 
-    # We assume items with type="dir" in the queries/ folder are language names
-    languages = sorted([item["name"] for item in data if item["type"] == "dir"])
+    # We assume directories in the queries/ folder are named after languages
+    languages = sorted([p.name for p in queries_path.iterdir() if p.is_dir()])
     log.info(f"Found {len(languages)} languages with queries")
     return languages
 
@@ -145,13 +128,13 @@ def process_parser_info(parser, parsers):
     return generate_grammar(parser, parsers[parser], parsers)
 
 
-def update_grammars():
+def update_grammars(plugin_path):
     """Update grammar definitions using nvim-treesitter's pinned parsers"""
-    parsers = fetch_pinned_parsers()
-    queries_list = fetch_available_queries()
+    parsers = fetch_pinned_parsers(plugin_path)
+    queries_list = fetch_available_queries(plugin_path)
 
     generated_file = """# generated by pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
-# Using parser data from https://github.com/nvim-treesitter/nvim-treesitter/blob/main/lua/nvim-treesitter/parsers.lua
+# Using parser data from ${vimPlugins.nvim-treesitter}/lua/nvim-treesitter/parsers.lua
 
 {
   buildGrammar,
@@ -195,7 +178,8 @@ def update_grammars():
 if __name__ == "__main__":
     logging.basicConfig(level=logging.INFO, format="%(levelname)s: %(message)s")
 
-    generated = update_grammars()
+    plugin_path = Path(os.environ["NVIM_TREESITTER"])
+    generated = update_grammars(plugin_path)
     output_path = Path(__file__).parent.parent.parent / "nvim-treesitter/generated.nix"
     log.info("Writing output to %s", output_path)
     with open(output_path, "w") as f:
diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 741b90f19b10..45031fbb89d8 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -24,6 +24,7 @@ import logging
 import os
 import textwrap
 from pathlib import Path
+import subprocess
 from typing import List, Tuple
 
 log = logging.getLogger("vim-updater")
@@ -160,7 +161,13 @@ class VimEditor(nixpkgs_plugin_update.Editor):
         # TODO this should probably be skipped when running outside a nixpkgs checkout
         if self.nvim_treesitter_updated:
             print("updating nvim-treesitter grammars")
-            generated = treesitter.update_grammars()
+            nvim_treesitter_path = subprocess.check_output(
+                ["nix-build", "-A", "vimPlugins.nvim-treesitter", "--no-out-link"],
+                text=True,
+                cwd=args.nixpkgs,
+            ).strip()
+
+            generated = treesitter.update_grammars(Path(nvim_treesitter_path))
             treesitter_generated_nix_path = os.path.join(
                 NIXPKGS_NVIMTREESITTER_FOLDER, "generated.nix"
             )
diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index 0c77e7ce745c..6f895a9f7655 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -6,11 +6,15 @@
   nix-prefetch-github,
   nix-prefetch-git,
   nurl,
+  luajit,
   python3Packages,
 
   # optional
   neovim-unwrapped,
 }:
+let
+  luaWithPackages = luajit.withPackages (ps: [ ps.json ]);
+in
 buildPythonApplication {
   pname = "vim-plugins-updater";
   version = "0.1";
@@ -23,7 +27,6 @@ buildPythonApplication {
   ];
 
   pythonPath = [
-    python3Packages.requests
     python3Packages.nixpkgs-plugin-update
   ];
 
@@ -42,6 +45,7 @@ buildPythonApplication {
         nix-prefetch-git
         neovim-unwrapped
         nurl
+        luaWithPackages
       ]
     }" --prefix PYTHONPATH : "${lib.sources.sourceByGlobs ./. [ "**/*.py" ]}" )
     wrapPythonPrograms
