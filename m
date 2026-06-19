From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python3Packages.jupyter-builder: init at 1.2.2
Date: Fri, 19 Jun 2026 02:56:48 +0000
Message-ID: <533165.patch.530bca2347c9@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/530bca2347c92a5a1a145ed2fdc0e1831ee1107a
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stefan Haan <stefan@kikeriki.at>
---
 .../jupyter-builder/default.nix               | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-builder/default.nix

diff --git a/pkgs/development/python-modules/jupyter-builder/default.nix b/pkgs/development/python-modules/jupyter-builder/default.nix
new file mode 100644
index 000000000000..9937acede927
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-builder/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-nodejs-version,
+
+  # dependencies
+  traitlets,
+  jupyter-core,
+  tomli,
+
+  # tests
+  copier,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jupyter-builder";
+  version = "1.2.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jupyterlab";
+    repo = "jupyter-builder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G6Do2g/WNULgLQo18v9FgVIbug4ls/KXNrMl8+gvD9s=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-nodejs-version
+  ];
+
+  dependencies = [
+    traitlets
+    jupyter-core
+    tomli
+  ];
+
+  nativeCheckInputs = [
+    copier
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Require internet access
+    "tests/test_tpl.py"
+  ];
+
+  meta = {
+    description = "Build tools for JupyterLab";
+    homepage = "https://github.com/jupyterlab/jupyter-builder";
+    changelog = "https://github.com/jupyterlab/jupyter-builder/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.jupyter ];
+    mainProgram = "jupyter-builder";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69f0a68415c2..adeb13b081cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8856,6 +8856,8 @@ self: super: with self; {
 
   jupyter-book = callPackage ../development/python-modules/jupyter-book { };
 
+  jupyter-builder = callPackage ../development/python-modules/jupyter-builder { };
+
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
 
   jupyter-cache = callPackage ../development/python-modules/jupyter-cache { };
