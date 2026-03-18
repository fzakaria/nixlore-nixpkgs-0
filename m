From: "Stefan Zabka" <stefan.zabka@camunda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: fix meta hooks on non-NixOS Nix installs
Date: Wed, 18 Mar 2026 21:04:41 +0000
Message-ID: <501148.patch.e6ec88af2867@nixpkgs.nixlore.dev>
In-Reply-To: <501148@nixpkgs.nixlore.dev>
References: <501148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501148/commits/e6ec88af286768a93c327d345696ac0a9b3af680
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/pre-commit/meta-hooks-pythonpath.patch | 11 +++++++++++
 pkgs/by-name/pr/pre-commit/package.nix                |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/pr/pre-commit/meta-hooks-pythonpath.patch

diff --git a/pkgs/by-name/pr/pre-commit/meta-hooks-pythonpath.patch b/pkgs/by-name/pr/pre-commit/meta-hooks-pythonpath.patch
new file mode 100644
index 000000000000..eb051dce025f
--- /dev/null
+++ b/pkgs/by-name/pr/pre-commit/meta-hooks-pythonpath.patch
@@ -0,0 +1,11 @@
+diff --git a/pre_commit/clientlib.py b/pre_commit/clientlib.py
+--- a/pre_commit/clientlib.py
++++ b/pre_commit/clientlib.py
+@@ -349,7 +349,8 @@ def _entry(modname: str) -> str:
+     """the hook `entry` is passed through `shlex.split()` by the command
+     runner, so to prevent issues with spaces and backslashes (on Windows)
+     it must be quoted here.
+     """
+-    return f'{shlex.quote(sys.executable)} -m pre_commit.meta_hooks.{modname}'
++    pythonpath = ':'.join(sys.path)
++    return f'env PYTHONPATH={shlex.quote(pythonpath)} {shlex.quote(sys.executable)} -m pre_commit.meta_hooks.{modname}'
diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 1a8436fdf13a..5fe6deb626ba 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -40,6 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./languages-use-the-hardcoded-path-to-python-binaries.patch
     ./hook-tmpl.patch
     ./pygrep-pythonpath.patch
+    ./meta-hooks-pythonpath.patch
   ];
 
   build-system = with python3Packages; [
