From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luarocks-packages-updater: validate generated Nix before replacing output
Date: Fri, 16 Oct 2026 14:18:19 +0000
Message-ID: <574856.patch.0e1094e4ce02@nixpkgs.nixlore.dev>
In-Reply-To: <574856@nixpkgs.nixlore.dev>
References: <574856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574856/commits/0e1094e4ce026f1654c75fa3d75fbfe2f7d06c9c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reject malformed or empty generator output as a row failure, including source-prefetch diagnostics emitted with a successful exit status. Format the assembled file before copying it so a formatter failure cannot overwrite the previous file.

Assisted-by: Codex (GPT-6.1 Sol)
---
 .../lu/luarocks-packages-updater/updater.py     | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 76d2a760ce90..becc1194c2d5 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -243,7 +243,7 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                 commit_files(self.nixpkgs_repo, msg, [args.outfile])
 
     def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
-        with tempfile.NamedTemporaryFile("w+") as f:
+        with tempfile.NamedTemporaryFile("w+", suffix=".nix") as f:
             f.write(HEADER)
             header2 = textwrap.dedent(
                 """
@@ -266,15 +266,14 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
             f.write(FOOTER)
             f.flush()
 
+            subprocess.run(["nixfmt", f.name], check=True)
+
             # if everything went fine, move the generated file to its destination
             # using copy since move doesn't work across disks
             shutil.copy(f.name, outfilename)
 
         print(f"updated {outfilename}")
 
-        # Format the generated file with nixfmt
-        subprocess.run(["nixfmt", outfilename], check=True)
-
     @property
     def attr_path(self):
         return "luaPackages"
@@ -525,13 +524,21 @@ def generate_pkg_nix(plug: LuaPlugin):
                 cmd.append(f"--lua-dir={lua_dir}")
 
         output = run_luarocks(cmd)
+        subprocess.run(
+            ["nixfmt", "-"],
+            input=output,
+            text=True,
+            stdout=subprocess.DEVNULL,
+            stderr=subprocess.PIPE,
+            check=True,
+        )
         ## FIXME: luarocks nix command output isn't formatted properly
         output = normalize_license_metadata(output)
         output = "callPackage(\n" + output.strip() + ") {};\n\n"
         return (plug, output, None)
     except subprocess.CalledProcessError as e:
         log.error("Failed to generate nix expression for %s: %s", plug.name, e)
-        return (plug, None, str(e))
+        return (plug, None, e.stderr or str(e))
 
 
 def main():
