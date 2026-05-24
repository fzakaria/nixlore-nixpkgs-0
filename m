From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: normalize license metadata
Date: Sun, 24 May 2026 19:30:52 +0000
Message-ID: <523736.patch.5412d1d2918e@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736/commits/5412d1d2918ef263e332193a0cc5f742a5b614c5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/luarocks-packages-updater/updater.py   | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 2cff160066e2..d09016ebf76d 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -66,6 +66,35 @@ FOOTER = (
     + "\n"
 )
 
+LICENSE_NORMALIZATION = {
+    "AGPL-3.0": "lib.licenses.agpl3Only",
+    "Apache 2": "lib.licenses.asl20",
+    "Apache 2.0": "lib.licenses.asl20",
+    "Apache-2.0": "lib.licenses.asl20",
+    "Apache License Version 2": "lib.licenses.asl20",
+    "BSD-2-Clause": "lib.licenses.bsd2",
+    "BSD-3-Clause": "lib.licenses.bsd3",
+    "GPL-2+": "lib.licenses.gpl2Plus",
+    "GPL-2.0": "lib.licenses.gpl2Only",
+    "GPL-2.0-only": "lib.licenses.gpl2Only",
+    "GPL-2.0-or-later": "lib.licenses.gpl2Plus",
+    "GPL-3.0": "lib.licenses.gpl3Only",
+    "GPL-3.0-only": "lib.licenses.gpl3Only",
+    "GPL-3.0-or-later": "lib.licenses.gpl3Plus",
+    "ISC": "lib.licenses.isc",
+    "LGPL-2.0": "lib.licenses.lgpl2Only",
+    "LGPL-2.1": "lib.licenses.lgpl21Only",
+    "LGPL-3.0": "lib.licenses.lgpl3Only",
+    "MIT": "lib.licenses.mit",
+    "MIT <http://opensource.org/licenses/MIT>": "lib.licenses.mit",
+    "MPL-2.0": "lib.licenses.mpl20",
+    "Unlicense": "lib.licenses.unlicense",
+    "2-clause BSD": "lib.licenses.bsd2",
+    "Two-clause BSD": "lib.licenses.bsd2",
+}
+
+LICENSE_FULL_NAME_RE = re.compile(r'(?P<indent>\s*)license\.fullName = "(?P<license>[^"]+)";')
+
 
 @dataclass
 class LuaPlugin:
@@ -105,6 +134,18 @@ def extract_rev(nix_expr: str) -> str | None:
     return None
 
 
+def normalize_license_metadata(nix_expr: str) -> str:
+    def replace(match: re.Match[str]) -> str:
+        license_full_name = match.group("license")
+        license_attr = LICENSE_NORMALIZATION.get(license_full_name)
+        if license_attr is None:
+            return match.group(0)
+        indent = match.group("indent")
+        return f"{indent}license = {license_attr};"
+
+    return LICENSE_FULL_NAME_RE.sub(replace, nix_expr)
+
+
 def commit_files(repo, message: str, files: list[Path]) -> None:
     worktree = repo.working_tree_dir
     paths = [str(path) for path in files]
@@ -470,6 +511,7 @@ def generate_pkg_nix(plug: LuaPlugin):
 
         output = run_luarocks(cmd)
         ## FIXME: luarocks nix command output isn't formatted properly
+        output = normalize_license_metadata(output)
         output = "callPackage(\n" + output.strip() + ") {};\n\n"
         return (plug, output, None)
     except subprocess.CalledProcessError as e:
