From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luarocks-packages-updater: fail when any package cannot regenerate
Date: Fri, 16 Oct 2026 14:18:20 +0000
Message-ID: <574856.patch.6e535213b946@nixpkgs.nixlore.dev>
In-Reply-To: <574856@nixpkgs.nixlore.dev>
References: <574856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574856/commits/6e535213b946fdfa73d547ce1555534a46a02a2f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping the previous expression protects existing packages, but does not make a failed regeneration successful. Report a nonzero result even when every failed row has a fallback. In per-package commit mode, attempt the remaining rows and keep successful updates before reporting the failures.

Assisted-by: Codex (GPT-6.1 Sol)
---
 .../lu/luarocks-packages-updater/updater.py   | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index becc1194c2d5..79125d42439e 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -130,6 +130,10 @@ class LuaPlugin:
         return self.name.replace(".", "-")
 
 
+class LuaUpdateError(RuntimeError):
+    pass
+
+
 def extract_version(nix_expr: str) -> str | None:
     match = re.search(r'version\s*=\s*"([^"]+)"', nix_expr)
     if match:
@@ -225,6 +229,7 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
             return
 
         assert self.nixpkgs_repo is not None
+        failed_packages = []
         for spec in specs:
             update = self.get_update(
                 str(args.input_file),
@@ -232,7 +237,11 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                 fetch_config,
                 to_update=[spec.name],
             )
-            _redirects, updated_plugins = update()
+            try:
+                _redirects, updated_plugins = update()
+            except LuaUpdateError:
+                failed_packages.append(spec.name)
+                continue
 
             for name, old_ver, new_ver in updated_plugins:
                 if old_ver == "init":
@@ -242,6 +251,9 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
 
                 commit_files(self.nixpkgs_repo, msg, [args.outfile])
 
+        if failed_packages:
+            raise LuaUpdateError(f"Failed to update Lua packages: {', '.join(failed_packages)}")
+
     def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
         with tempfile.NamedTemporaryFile("w+", suffix=".nix") as f:
             f.write(HEADER)
@@ -395,11 +407,8 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                     r = extract_rev(expr)
                     old_versions[name] = f"{v}-{r}" if r else v
 
-            try:
-                pool = Pool(processes=config.proc)
+            with Pool(processes=config.proc) as pool:
                 results = pool.map(generate_pkg_nix, specs_to_process)
-            finally:
-                pass
 
             results_map = {}
             for plug, nix_expr, error in results:
@@ -442,6 +451,7 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                 log.error("The following plugins failed to update:")
                 for plug, error in errors:
                     log.error("%s: %s", plug.name, error)
+                raise LuaUpdateError(f"Failed to update Lua packages: {', '.join(plug.name for plug, _ in errors)}")
 
             redirects: Redirects = {}
             return redirects, updated_plugins
