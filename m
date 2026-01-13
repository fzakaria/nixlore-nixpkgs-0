From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.colorscript: init at 2024.2.3
Date: Tue, 13 Jan 2026 18:18:36 +0000
Message-ID: <479770.patch.7c1c262faf66@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/7c1c262faf66339910c638f7dbe0242be2d37d35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for functionality with text, escape codes, octal and
hexadecimal codes, and other data

https://pypi.org/project/ColorScript/
---
 pkgs/by-name/gh/ghost/package.nix             | 20 +++++------
 .../python-modules/colorscript/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 44 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/python-modules/colorscript/default.nix

diff --git a/pkgs/by-name/gh/ghost/package.nix b/pkgs/by-name/gh/ghost/package.nix
index 1ee042d1cd63..daa9b6be9fd1 100644
--- a/pkgs/by-name/gh/ghost/package.nix
+++ b/pkgs/by-name/gh/ghost/package.nix
@@ -4,23 +4,19 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ghost";
-  version = "8.0.0";
+  version = "8.0.0-unstable-2025-11-01";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "EntySec";
     repo = "Ghost";
-    rev = version;
-    sha256 = "13p3inw7v55na8438awr692v9vb7zgf5ggxpha9r3m8vfm3sb4iz";
+    rev = "bf38c7e62e510caa1229e797ca3276e426235b03";
+    hash = "sha256-c1mcx5mG45Rm/oJ+XFCo5uJqcqPQGgZnxRs7OcU8q+0=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     adb-shell
@@ -33,9 +29,9 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = {
     description = "Android post-exploitation framework";
-    mainProgram = "ghost";
     homepage = "https://github.com/EntySec/ghost";
-    license = with lib.licenses; [ mit ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ghost";
   };
-}
+})
diff --git a/pkgs/development/python-modules/colorscript/default.nix b/pkgs/development/python-modules/colorscript/default.nix
new file mode 100644
index 000000000000..826e54480b0a
--- /dev/null
+++ b/pkgs/development/python-modules/colorscript/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colorscript";
+  version = "1.0.0-unstable-2024-09-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EntySec";
+    repo = "ColorScript";
+    # https://github.com/EntySec/ColorScript/issues/4
+    rev = "b98ec077fd2faa700ac5c6dafa0cdd17f649ffbc";
+    hash = "sha256-xiN9wln0HU/gs6+L8QN4rmp72KUCAPWO/l2A7te64L0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "colorscript" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Module for functionality with text, escape codes, octal and hexadecimal codes, and other data";
+    homepage = "https://github.com/EntySec/ColorScript";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..955e34769427 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2994,6 +2994,8 @@ self: super: with self; {
 
   colormath2 = callPackage ../development/python-modules/colormath2 { };
 
+  colorscript = callPackage ../development/python-modules/colorscript { };
+
   colorspacious = callPackage ../development/python-modules/colorspacious { };
 
   colorthief = callPackage ../development/python-modules/colorthief { };
