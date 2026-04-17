From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pythonPackages.cutie: init at 0.3.2
Date: Fri, 17 Apr 2026 02:49:36 +0000
Message-ID: <510770.patch.b2e6d26481c9@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/b2e6d26481c9cd116d5735dbcc503c64fc2b21f3
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cutie/default.nix          | 45 +++++++++++++++++++
 .../cutie/imp-to-importlib.patch              | 22 +++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/cutie/default.nix
 create mode 100644 pkgs/development/python-modules/cutie/imp-to-importlib.patch

diff --git a/pkgs/development/python-modules/cutie/default.nix b/pkgs/development/python-modules/cutie/default.nix
new file mode 100644
index 000000000000..9f77d61a5077
--- /dev/null
+++ b/pkgs/development/python-modules/cutie/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  colorama,
+  readchar,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cutie";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+
+    hash = "sha256-B5je6Y5x2E68AaElFVyNlMlsydBM9pKU2Lmmjt2TaW0=";
+  };
+
+  patches = [
+    ./imp-to-importlib.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colorama
+    readchar
+  ];
+
+  meta = {
+    changelog = "https://github.com/Kamik423/cutie/releases/tag/${finalAttrs.version}";
+    description = "Toolkit for TUI prompts";
+    homepage = "https://github.com/Kamik423/cutie";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chordtoll ];
+  };
+})
diff --git a/pkgs/development/python-modules/cutie/imp-to-importlib.patch b/pkgs/development/python-modules/cutie/imp-to-importlib.patch
new file mode 100644
index 000000000000..7b3fd3bc2661
--- /dev/null
+++ b/pkgs/development/python-modules/cutie/imp-to-importlib.patch
@@ -0,0 +1,22 @@
+diff --git a/setup.py b/setup.py
+index 525b7ab..1f1806e 100755
+--- a/setup.py
++++ b/setup.py
+@@ -1,7 +1,7 @@
+ """Setup module for PyPI / pip integration.
+ """
+ 
+-import imp
++import types
+ 
+ import setuptools
+ 
+@@ -12,7 +12,7 @@ with open("cutie.py", encoding="utf-8") as file:
+     # only go to first import since that module is not yet installed
+     CUTIE_CONTENTS = file.read().split("import")[0]
+ 
+-cutie = imp.new_module("cutie")
++cutie = types.ModuleType("cutie")
+ exec(CUTIE_CONTENTS, cutie.__dict__)
+ 
+ setuptools.setup(
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02bfc228cca1..b60ae8d65aa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3428,6 +3428,8 @@ self: super: with self; {
 
   cut-cross-entropy = callPackage ../development/python-modules/cut-cross-entropy { };
 
+  cutie = callPackage ../development/python-modules/cutie { };
+
   cv2-enumerate-cameras = callPackage ../development/python-modules/cv2-enumerate-cameras { };
 
   cvelib = callPackage ../development/python-modules/cvelib { };
