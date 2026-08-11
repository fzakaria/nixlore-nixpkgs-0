From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jrl-cmakemodules-scripts: add new check dependency
Date: Tue, 11 Aug 2026 11:24:17 +0000
Message-ID: <551441.patch.9fd9b12cdd47@nixpkgs.nixlore.dev>
In-Reply-To: <551441@nixpkgs.nixlore.dev>
References: <551441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551441/commits/9fd9b12cdd47d4706ba875500831203e9eea1de9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follows #551338 to fix:
```python
=========================== short test summary info ============================
FAILED test_jrl_release.py::test_discover_package_roots_respects_gitignore - FileNotFoundError: [Errno 2] No such file or directory: 'git'
FAILED test_jrl_release.py::test_discover_package_roots_skips_submodules - FileNotFoundError: [Errno 2] No such file or directory: 'git'
FAILED test_jrl_release.py::test_git_submodule_dirs_empty_without_gitmodules - FileNotFoundError: [Errno 2] No such file or directory: 'git'
======================== 3 failed, 112 passed in 1.02s =========================
```
---
 pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
index 2bce816b5831..70c72be8037b 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
@@ -1,5 +1,6 @@
 {
   jrl-cmakemodules,
+  gitMinimal,
   python3Packages,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -21,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    gitMinimal
     python3Packages.pytest-mock
     python3Packages.pytestCheckHook
   ];
