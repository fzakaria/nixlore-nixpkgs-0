From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.knx-telegram-store: 0.12.0 -> 0.14.0
Date: Wed, 07 Oct 2026 16:29:32 +0000
Message-ID: <571402.patch.c4017e471fe0@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/c4017e471fe0f0bfc054c8639a6f1d15d0e25382
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/XKNX/knx-telegram-store/releases/tag/v0.14.0
---
 .../python-modules/knx-telegram-store/default.nix  | 14 ++++++++++++--
 .../knx-telegram-store/preserve-pythonpath.patch   | 13 +++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/knx-telegram-store/preserve-pythonpath.patch

diff --git a/pkgs/development/python-modules/knx-telegram-store/default.nix b/pkgs/development/python-modules/knx-telegram-store/default.nix
index 39140fc6b66c..57b1532c72bc 100644
--- a/pkgs/development/python-modules/knx-telegram-store/default.nix
+++ b/pkgs/development/python-modules/knx-telegram-store/default.nix
@@ -2,6 +2,7 @@
   aiosqlite,
   asyncpg,
   buildPythonPackage,
+  defusedxml,
   fetchFromGitHub,
   lib,
   pytest-asyncio,
@@ -13,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knx-telegram-store";
-  version = "0.12.0";
+  version = "0.14.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,13 +23,22 @@ buildPythonPackage (finalAttrs: {
     owner = "XKNX";
     repo = "knx-telegram-store";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-otHKGgWjo8j6jlWlD7ojh/3LGlR41hQQGueCxvocCM4=";
+    hash = "sha256-1IXoFZ2owTTmV9WEhS8ss5s049ciV4tsnJUHtVQN51c=";
   };
 
+  patches = [
+    # Preserve PYTHONPATH when calling sys.executable
+    ./preserve-pythonpath.patch
+  ];
+
   build-system = [
     setuptools
   ];
 
+  dependencies = [
+    defusedxml
+  ];
+
   optional-dependencies = {
     postgres = [
       asyncpg
diff --git a/pkgs/development/python-modules/knx-telegram-store/preserve-pythonpath.patch b/pkgs/development/python-modules/knx-telegram-store/preserve-pythonpath.patch
new file mode 100644
index 000000000000..552fdc7f903d
--- /dev/null
+++ b/pkgs/development/python-modules/knx-telegram-store/preserve-pythonpath.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/test_optional_dependencies.py b/tests/test_optional_dependencies.py
+index 77c0002..affdd05 100644
+--- a/tests/test_optional_dependencies.py
++++ b/tests/test_optional_dependencies.py
+@@ -22,7 +22,7 @@ sys.meta_path.insert(0, BlockSQLAlchemy())
+ 
+ def _run_script(script: str) -> None:
+     env = os.environ.copy()
+-    env["PYTHONPATH"] = str(_PROJECT_ROOT / "src")
++    env["PYTHONPATH"] = env["PYTHONPATH"] + f":{_PROJECT_ROOT / 'src'}"
+     result = subprocess.run(
+         [sys.executable, "-c", script],
+         cwd=_PROJECT_ROOT,
