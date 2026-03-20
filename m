From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sudoku-engine: init at 2.0.0
Date: Fri, 20 Mar 2026 12:05:47 +0000
Message-ID: <501608.patch.56fcff367d95@nixpkgs.nixlore.dev>
In-Reply-To: <501608@nixpkgs.nixlore.dev>
References: <501608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501608/commits/56fcff367d95d89f8e96be9b0b7e5bbc9a14790a
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sudoku-engine/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sudoku-engine/default.nix

diff --git a/pkgs/development/python-modules/sudoku-engine/default.nix b/pkgs/development/python-modules/sudoku-engine/default.nix
new file mode 100644
index 000000000000..e8a4696ed079
--- /dev/null
+++ b/pkgs/development/python-modules/sudoku-engine/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "sudoku-engine";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "sudoku_engine";
+    inherit version;
+    hash = "sha256-5SjxeztClL/jL3bhCG1LoXyv0Op2DuA22qDKzX2Xa0M=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "sudoku"
+  ];
+
+  meta = {
+    description = "A simple Python package that generates and solves m x n Sudoku puzzles";
+    homepage = "https://pypi.org/project/sudoku-engine/";
+    teams = [ lib.teams.gnome-circle ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f614f764f23..e75aef083155 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18691,6 +18691,8 @@ self: super: with self; {
 
   sudachipy = callPackage ../development/python-modules/sudachipy { };
 
+  sudoku-engine = callPackage ../development/python-modules/sudoku-engine { };
+
   suds = callPackage ../development/python-modules/suds { };
 
   suds-community = callPackage ../development/python-modules/suds-community { };
