From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: support initial maintainer
Date: Tue, 21 Jul 2026 13:16:08 +0000
Message-ID: <544218.patch.3ba52b0d7ac6@nixpkgs.nixlore.dev>
In-Reply-To: <544218@nixpkgs.nixlore.dev>
References: <544218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544218/commits/3ba52b0d7ac66e1ed0bd7e94a5ce06ef04258da2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow passing `--maintainers` to add the maintainers for a new package
creation.
---
 doc/languages-frameworks/lua.section.md                  | 5 ++++-
 pkgs/by-name/lu/luarocks-packages-updater/updater.py     | 9 ++++++++-
 .../src/nixpkgs_plugin_update/__init__.py                | 4 ++++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index 97161970d8e4..f26ba801f8a1 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -167,9 +167,12 @@ To add a new package without updating all packages, run
 ```sh
 
 nix-shell -p luarocks-packages-updater
-luarocks-packages-updater add <package-name>
+luarocks-packages-updater add [--maintainers "<maintainer>"] <package-name>
 ```
 
+The optional `--maintainers` argument accepts a space-separated list of nixpkgs maintainer names.
+When omitted, the package is added without maintainers.
+
 [luarocks2nix](https://github.com/nix-community/luarocks) is a tool capable of generating nix derivations from both rockspec and src.rock (and favors the src.rock).
 The automation only goes so far though and some packages need to be customized.
 These customizations go in [pkgs/development/lua-modules/overrides.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/lua-modules/overrides.nix).
diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 80221bc6c75a..03b59098fda0 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -182,6 +182,13 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
         parser.set_defaults(proc=1, update_only=None)
         return parser
 
+    def configure_add_parser(self, parser):
+        parser.add_argument(
+            "--maintainers",
+            default="",
+            help="Space-separated nixpkgs maintainer names to add to each package",
+        )
+
     def get_current_plugins(self, _config: FetchConfig, _nixpkgs: str):
         return []
 
@@ -340,7 +347,7 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                 "server": "",
                 "version": "",
                 "luaversion": "",
-                "maintainers": "",
+                "maintainers": args.maintainers,
             }
             existing_entries.append(new_entry)
 
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index 612fa0823bdf..563d3294148b 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -1037,6 +1037,9 @@ class Editor:
     def rewrite_input(self, *args, **kwargs):
         return rewrite_input(*args, **kwargs)
 
+    def configure_add_parser(self, _parser: argparse.ArgumentParser) -> None:
+        """Add updater-specific arguments to the add subcommand."""
+
     def create_parser(self):
         common = argparse.ArgumentParser(
             add_help=False,
@@ -1122,6 +1125,7 @@ class Editor:
             nargs="+",
             help=f"Plugin to add to {self.attr_path} from Github in the form owner/repo",
         )
+        self.configure_add_parser(padd)
 
         pupdate = subparsers.add_parser(
             "update",
