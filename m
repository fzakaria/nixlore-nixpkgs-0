From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cppimport: init at 26.04.17
Date: Thu, 22 Oct 2026 06:14:26 +0000
Message-ID: <577198.patch.ed2a46ac8758@nixpkgs.nixlore.dev>
In-Reply-To: <577198@nixpkgs.nixlore.dev>
References: <577198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577198/commits/ed2a46ac8758b72a3bc9a8e671e27aa05c5e6186
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/cppimport/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/cppimport/default.nix

diff --git a/pkgs/development/python-modules/cppimport/default.nix b/pkgs/development/python-modules/cppimport/default.nix
new file mode 100644
index 000000000000..9b5db38adbd0
--- /dev/null
+++ b/pkgs/development/python-modules/cppimport/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  filelock,
+  mako,
+  pybind11,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cppimport";
+  version = "26.04.17";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tbenthompson";
+    repo = "cppimport";
+    tag = finalAttrs.version;
+    hash = "sha256-uhKBqNij2F/3jmVsfFq6/0bPmgHrPNAA6zarh0Cjua4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # setuptools builds the extensions at run time.
+  dependencies = [
+    filelock
+    mako
+    pybind11
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "cppimport" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Import C or C++ files directly from Python";
+    homepage = "https://github.com/tbenthompson/cppimport";
+    changelog = "https://github.com/tbenthompson/cppimport/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ connorbaker ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 357336fe9d0a..57ea7e304066 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3775,6 +3775,8 @@ self: super: with self; {
 
   cppheaderparser = callPackage ../development/python-modules/cppheaderparser { };
 
+  cppimport = callPackage ../development/python-modules/cppimport { };
+
   cppy = callPackage ../development/python-modules/cppy { };
 
   cpufeature = callPackage ../development/python-modules/cpufeature { };
