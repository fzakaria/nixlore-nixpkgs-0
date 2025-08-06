From: "Hendrik Heil" <hendrik@stafftastic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyqtree: init at 1.0.0
Date: Wed, 06 Aug 2025 09:55:33 +0000
Message-ID: <431406.patch.50359f252c78@nixpkgs.nixlore.dev>
In-Reply-To: <431406@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406/commits/50359f252c78930ad6117f1f7ccf2a34fd844af8
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtree/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtree/default.nix

diff --git a/pkgs/development/python-modules/pyqtree/default.nix b/pkgs/development/python-modules/pyqtree/default.nix
new file mode 100644
index 000000000000..8e90205355f2
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtree/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "pyqtree";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "Pyqtree";
+    inherit version;
+    hash = "sha256-TzbVFg3fFw1yRenHECpFIRuFADOD3VUrbNEJ5QzDr4E=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pyqtree" ];
+
+  meta = {
+    changelog = "https://github.com/karimbahgat/Pyqtree/blob/v${version}/CHANGELOG.md";
+    description = "Pure Python quad tree spatial index for GIS or rendering usage";
+    homepage = "https://github.com/karimbahgat/Pyqtree";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hendrikheil ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f2eed67669f..0c4854480908 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13666,6 +13666,8 @@ self: super: with self; {
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
+  pyqtree = callPackage ../development/python-modules/pyqtree { };
+
   pyqtwebengine = callPackage ../development/python-modules/pyqtwebengine { };
 
   pyquaternion = callPackage ../development/python-modules/pyquaternion { };
