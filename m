From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmake2cmake: migrate to by-name
Date: Fri, 06 Feb 2026 15:18:12 +0000
Message-ID: <487648.patch.64acf1a48510@nixpkgs.nixlore.dev>
In-Reply-To: <487648@nixpkgs.nixlore.dev>
References: <487648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487648/commits/64acf1a48510e6e39225b20ea84ccccc57c6923a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qm/qmake2cmake/fix-locations.patch        | 22 ++++++++
 pkgs/by-name/qm/qmake2cmake/package.nix       | 45 ++++++++++++++++
 pkgs/tools/misc/qmake2cmake/default.nix       | 52 -------------------
 .../misc/qmake2cmake/fix-locations.patch      | 22 --------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 67 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/qm/qmake2cmake/fix-locations.patch
 create mode 100644 pkgs/by-name/qm/qmake2cmake/package.nix
 delete mode 100644 pkgs/tools/misc/qmake2cmake/default.nix
 delete mode 100644 pkgs/tools/misc/qmake2cmake/fix-locations.patch

diff --git a/pkgs/by-name/qm/qmake2cmake/fix-locations.patch b/pkgs/by-name/qm/qmake2cmake/fix-locations.patch
new file mode 100644
index 000000000000..33b22382e214
--- /dev/null
+++ b/pkgs/by-name/qm/qmake2cmake/fix-locations.patch
@@ -0,0 +1,22 @@
+diff --git a/src/qmake2cmake/run_pro2cmake.py b/src/qmake2cmake/run_pro2cmake.py
+index fd3e11a..bdbadb0 100755
+--- a/src/qmake2cmake/run_pro2cmake.py
++++ b/src/qmake2cmake/run_pro2cmake.py
+@@ -194,7 +194,6 @@ def run(all_files: typing.List[str], pro2cmake: str, args: argparse.Namespace) -
+     ) -> typing.Tuple[int, str, str]:
+         filename, index, total = data
+         pro2cmake_args = []
+-        pro2cmake_args.append(sys.executable)
+         pro2cmake_args.append(pro2cmake)
+         if args.min_qt_version:
+             pro2cmake_args += ["--min-qt-version", args.min_qt_version]
+@@ -257,8 +256,7 @@ def run(all_files: typing.List[str], pro2cmake: str, args: argparse.Namespace) -
+ def main() -> None:
+     args = parse_command_line()
+ 
+-    script_path = os.path.dirname(os.path.abspath(__file__))
+-    pro2cmake = os.path.join(script_path, "pro2cmake.py")
++    pro2cmake = os.path.join(os.path.dirname(sys.argv[0]), "qmake2cmake")
+     base_path = args.path
+ 
+     all_files = find_all_pro_files(base_path, args)
diff --git a/pkgs/by-name/qm/qmake2cmake/package.nix b/pkgs/by-name/qm/qmake2cmake/package.nix
new file mode 100644
index 000000000000..139e55abb42c
--- /dev/null
+++ b/pkgs/by-name/qm/qmake2cmake/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchgit,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonPackage {
+  pname = "qmake2cmake";
+  version = "1.0.8";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://codereview.qt-project.org/qt/qmake2cmake";
+    # v1.0.8 is untagged
+    rev = "2ae9ac3a5a657f58d7eea0824ead217e495d048b";
+    hash = "sha256-LLP/sdFNsBYrz9gAh76QymtK71T+ZyknTGJiHGJnanU=";
+  };
+
+  patches = [
+    ./fix-locations.patch
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.packaging
+    python3Packages.platformdirs
+    python3Packages.portalocker
+    python3Packages.pyparsing
+    python3Packages.sympy
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Tool to convert qmake .pro files to CMakeLists.txt";
+    homepage = "https://wiki.qt.io/Qmake2cmake";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/tools/misc/qmake2cmake/default.nix b/pkgs/tools/misc/qmake2cmake/default.nix
deleted file mode 100644
index f81f93f11d5c..000000000000
--- a/pkgs/tools/misc/qmake2cmake/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchgit,
-  packaging,
-  platformdirs,
-  portalocker,
-  pyparsing,
-  setuptools,
-  sympy,
-  pytestCheckHook,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage {
-  pname = "qmake2cmake";
-  version = "1.0.8";
-  pyproject = true;
-
-  src = fetchgit {
-    url = "https://codereview.qt-project.org/qt/qmake2cmake";
-    # v1.0.8 is untagged
-    rev = "2ae9ac3a5a657f58d7eea0824ead217e495d048b";
-    hash = "sha256-LLP/sdFNsBYrz9gAh76QymtK71T+ZyknTGJiHGJnanU=";
-  };
-
-  patches = [
-    ./fix-locations.patch
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    packaging
-    platformdirs
-    portalocker
-    pyparsing
-    sympy
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  meta = {
-    description = "Tool to convert qmake .pro files to CMakeLists.txt";
-    homepage = "https://wiki.qt.io/Qmake2cmake";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ wegank ];
-  };
-}
diff --git a/pkgs/tools/misc/qmake2cmake/fix-locations.patch b/pkgs/tools/misc/qmake2cmake/fix-locations.patch
deleted file mode 100644
index 33b22382e214..000000000000
--- a/pkgs/tools/misc/qmake2cmake/fix-locations.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/qmake2cmake/run_pro2cmake.py b/src/qmake2cmake/run_pro2cmake.py
-index fd3e11a..bdbadb0 100755
---- a/src/qmake2cmake/run_pro2cmake.py
-+++ b/src/qmake2cmake/run_pro2cmake.py
-@@ -194,7 +194,6 @@ def run(all_files: typing.List[str], pro2cmake: str, args: argparse.Namespace) -
-     ) -> typing.Tuple[int, str, str]:
-         filename, index, total = data
-         pro2cmake_args = []
--        pro2cmake_args.append(sys.executable)
-         pro2cmake_args.append(pro2cmake)
-         if args.min_qt_version:
-             pro2cmake_args += ["--min-qt-version", args.min_qt_version]
-@@ -257,8 +256,7 @@ def run(all_files: typing.List[str], pro2cmake: str, args: argparse.Namespace) -
- def main() -> None:
-     args = parse_command_line()
- 
--    script_path = os.path.dirname(os.path.abspath(__file__))
--    pro2cmake = os.path.join(script_path, "pro2cmake.py")
-+    pro2cmake = os.path.join(os.path.dirname(sys.argv[0]), "qmake2cmake")
-     base_path = args.path
- 
-     all_files = find_all_pro_files(base_path, args)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c516d2d0e4a2..e1504c640c65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12779,8 +12779,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  qmake2cmake = python3Packages.callPackage ../tools/misc/qmake2cmake { };
-
   sail-riscv = callPackage ../applications/virtualization/sail-riscv {
     inherit (ocamlPackages) sail;
   };
