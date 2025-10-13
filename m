From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.pycrashreport: init at 1.2.7
Date: Mon, 13 Oct 2025 03:47:53 +0000
Message-ID: <451546.patch.7cf12b6e7288@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/7cf12b6e7288130dada78c3aac34c82f25969675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycrashreport/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycrashreport/default.nix

diff --git a/pkgs/development/python-modules/pycrashreport/default.nix b/pkgs/development/python-modules/pycrashreport/default.nix
new file mode 100644
index 000000000000..05f5cf24022f
--- /dev/null
+++ b/pkgs/development/python-modules/pycrashreport/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  cached-property,
+  click,
+  fetchFromGitHub,
+  la-panic,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "pycrashreport";
+  version = "1.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "doronz88";
+    repo = "pycrashreport";
+    tag = "v${version}";
+    hash = "sha256-QhHjQO/swoFYKlHaqpaU1qIGwHIK5Eq3ZHrFJEHZbWs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    cached-property
+    click
+    la-panic
+  ];
+
+  pythonImportsCheck = [ "pycrashreport" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/doronz88/pycrashreport/releases/tag/${src.tag}";
+    description = "Python3 parser for Apple's crash reports";
+    homepage = "https://github.com/doronz88/pycrashreport";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "pycrashreport";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65b9e201129b..25e69c93f00e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12822,6 +12822,8 @@ self: super: with self; {
 
   pycparser = callPackage ../development/python-modules/pycparser { };
 
+  pycrashreport = callPackage ../development/python-modules/pycrashreport { };
+
   pycrc = callPackage ../development/python-modules/pycrc { };
 
   pycrdt = callPackage ../development/python-modules/pycrdt { };
