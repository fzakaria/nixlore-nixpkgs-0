From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.sphinxcontrib-restbuilder: init at 0.3
Date: Thu, 13 Aug 2026 16:56:29 +0000
Message-ID: <552348.patch.6435307ab70d@nixpkgs.nixlore.dev>
In-Reply-To: <552348@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348/commits/6435307ab70d54c282b6efafb614cdb154056fec
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sphinx reST builder used by formulas setup long_description tests.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 .../sphinxcontrib-restbuilder/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix
new file mode 100644
index 000000000000..0cc722cdb8c3
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  setuptools,
+  sphinx,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sphinxcontrib-restbuilder";
+  version = "0.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "restbuilder";
+    tag = finalAttrs.version;
+    hash = "sha256-gm3TxcKorRBn1UcqlZtfjBAshNTE1smgLseSM7dddC0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ sphinx ];
+
+  postPatch = ''
+    # pkg_resources.declare_namespace shadows other sphinxcontrib.* packages
+    substituteInPlace setup.py \
+      --replace-fail "from setuptools import setup, find_packages" "from setuptools import setup, find_namespace_packages" \
+      --replace-fail "packages=find_packages(exclude=['tests'])," "packages=find_namespace_packages(exclude=['tests*'])," \
+      --replace-fail "namespace_packages=['sphinxcontrib']," ""
+    rm -f sphinxcontrib/__init__.py
+    # Sphinx 9: versionadded wording is "Added in", goldens still say "New in"
+    substituteInPlace tests/expected/sphinx-directives/versionadded.rst \
+      --replace-fail "New in version" "Added in version"
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "sphinxcontrib" ];
+
+  pythonImportsCheck = [ "sphinxcontrib.writers.rst" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Sphinx extension to output reST files";
+    homepage = "https://github.com/sphinx-contrib/restbuilder";
+    changelog = "https://github.com/sphinx-contrib/restbuilder/blob/${finalAttrs.version}/CHANGES.rst";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b1b69f8b413..f6d9e58b44e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19366,6 +19366,8 @@ self: super: with self; {
 
   sphinxcontrib-qthelp = callPackage ../development/python-modules/sphinxcontrib-qthelp { };
 
+  sphinxcontrib-restbuilder = callPackage ../development/python-modules/sphinxcontrib-restbuilder { };
+
   sphinxcontrib-seqdiag = callPackage ../development/python-modules/sphinxcontrib-seqdiag { };
 
   sphinxcontrib-serializinghtml =
