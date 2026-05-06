From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ament-lint-auto: init at 0.21.4
Date: Wed, 06 May 2026 22:03:41 +0000
Message-ID: <517456.patch.50bba9b52740@nixpkgs.nixlore.dev>
In-Reply-To: <517456@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456/commits/50bba9b52740d3a7558763f5161e7f59070d346e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude for the XML_CATALOG_FILES env var
---
 .../am/ament-cmake-clang-format/package.nix   | 35 +++++++++
 .../am/ament-cmake-clang-tidy/package.nix     | 35 +++++++++
 .../am/ament-cmake-copyright/package.nix      | 35 +++++++++
 .../am/ament-cmake-cppcheck/package.nix       | 35 +++++++++
 .../am/ament-cmake-cpplint/package.nix        | 35 +++++++++
 .../by-name/am/ament-cmake-flake8/package.nix | 35 +++++++++
 .../am/ament-cmake-lint-cmake/package.nix     | 35 +++++++++
 pkgs/by-name/am/ament-cmake-mypy/package.nix  | 35 +++++++++
 .../by-name/am/ament-cmake-pclint/package.nix | 35 +++++++++
 .../by-name/am/ament-cmake-pep257/package.nix | 35 +++++++++
 .../am/ament-cmake-pycodestyle/package.nix    | 35 +++++++++
 .../am/ament-cmake-pyflakes/package.nix       | 35 +++++++++
 .../am/ament-cmake-python-test/package.nix    |  2 +-
 .../am/ament-cmake-uncrustify/package.nix     | 35 +++++++++
 .../am/ament-cmake-xmllint/package.nix        | 35 +++++++++
 pkgs/by-name/am/ament-lint-auto/package.nix   | 31 ++++++++
 pkgs/by-name/am/ament-lint-common/package.nix | 35 +++++++++
 .../ament-clang-format/default.nix            | 35 +++++++++
 .../ament-clang-tidy/default.nix              | 36 +++++++++
 .../ament-copyright/default.nix               | 41 ++++++++++
 .../python-modules/ament-cppcheck/default.nix | 32 ++++++++
 .../python-modules/ament-cpplint/default.nix  | 32 ++++++++
 .../python-modules/ament-flake8/default.nix   | 37 +++++++++
 .../ament-lint-cmake/default.nix              | 32 ++++++++
 .../python-modules/ament-lint/default.nix     | 34 ++++++++
 .../python-modules/ament-mypy/default.nix     | 53 +++++++++++++
 .../python-modules/ament-pclint/default.nix   | 32 ++++++++
 .../python-modules/ament-pep257/default.nix   | 37 +++++++++
 .../ament-pycodestyle/default.nix             | 32 ++++++++
 .../python-modules/ament-pyflakes/default.nix | 32 ++++++++
 .../ament-uncrustify/default.nix              | 32 ++++++++
 .../python-modules/ament-xmllint/default.nix  | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 30 +++++++
 33 files changed, 1162 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/am/ament-cmake-clang-format/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-clang-tidy/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-copyright/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-cppcheck/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-cpplint/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-flake8/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-lint-cmake/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-mypy/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-pclint/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-pep257/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-pycodestyle/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-pyflakes/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-uncrustify/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-xmllint/package.nix
 create mode 100644 pkgs/by-name/am/ament-lint-auto/package.nix
 create mode 100644 pkgs/by-name/am/ament-lint-common/package.nix
 create mode 100644 pkgs/development/python-modules/ament-clang-format/default.nix
 create mode 100644 pkgs/development/python-modules/ament-clang-tidy/default.nix
 create mode 100644 pkgs/development/python-modules/ament-copyright/default.nix
 create mode 100644 pkgs/development/python-modules/ament-cppcheck/default.nix
 create mode 100644 pkgs/development/python-modules/ament-cpplint/default.nix
 create mode 100644 pkgs/development/python-modules/ament-flake8/default.nix
 create mode 100644 pkgs/development/python-modules/ament-lint-cmake/default.nix
 create mode 100644 pkgs/development/python-modules/ament-lint/default.nix
 create mode 100644 pkgs/development/python-modules/ament-mypy/default.nix
 create mode 100644 pkgs/development/python-modules/ament-pclint/default.nix
 create mode 100644 pkgs/development/python-modules/ament-pep257/default.nix
 create mode 100644 pkgs/development/python-modules/ament-pycodestyle/default.nix
 create mode 100644 pkgs/development/python-modules/ament-pyflakes/default.nix
 create mode 100644 pkgs/development/python-modules/ament-uncrustify/default.nix
 create mode 100644 pkgs/development/python-modules/ament-xmllint/default.nix

diff --git a/pkgs/by-name/am/ament-cmake-clang-format/package.nix b/pkgs/by-name/am/ament-cmake-clang-format/package.nix
new file mode 100644
index 000000000000..726581dde630
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-clang-format/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-clang-format";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_clang_format/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_clang_format to lint C / C++ code using clang format";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-clang-tidy/package.nix b/pkgs/by-name/am/ament-cmake-clang-tidy/package.nix
new file mode 100644
index 000000000000..bf815d34d441
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-clang-tidy/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-clang-tidy";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_clang_tidy/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_clang_tidy to lint C / C++ code using clang tidy";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-copyright/package.nix b/pkgs/by-name/am/ament-cmake-copyright/package.nix
new file mode 100644
index 000000000000..dc60f20bdc23
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-copyright/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-copyright";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_copyright/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_copyright to check every source file contains copyright reference";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-cppcheck/package.nix b/pkgs/by-name/am/ament-cmake-cppcheck/package.nix
new file mode 100644
index 000000000000..179b9de47796
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-cppcheck/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-cppcheck";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_cppcheck/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_cppcheck to perform static code analysis on C/C++ code using Cppcheck";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-cpplint/package.nix b/pkgs/by-name/am/ament-cmake-cpplint/package.nix
new file mode 100644
index 000000000000..55a8edb5490e
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-cpplint/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-cpplint";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_cpplint/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_cpplint to lint C / C++ code using cpplint";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-flake8/package.nix b/pkgs/by-name/am/ament-cmake-flake8/package.nix
new file mode 100644
index 000000000000..b4de5b47b69c
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-flake8/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-flake8";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_flake8/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_flake8 to check code syntax and style conventions with flake8";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-lint-cmake/package.nix b/pkgs/by-name/am/ament-cmake-lint-cmake/package.nix
new file mode 100644
index 000000000000..0a026a48c7c2
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-lint-cmake/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-lint-cmake";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_lint_cmake/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_lint_cmake to lint CMake code using cmakelint";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-mypy/package.nix b/pkgs/by-name/am/ament-cmake-mypy/package.nix
new file mode 100644
index 000000000000..626c97f2e669
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-mypy/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-mypy";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_mypy/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_mypy to perform static type analysis on python code with mypy";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-pclint/package.nix b/pkgs/by-name/am/ament-cmake-pclint/package.nix
new file mode 100644
index 000000000000..e2bc9e0d5c84
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-pclint/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-pclint";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_pclint/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_pclint to perform static code analysis on C/C++ code using PC-lint";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-pep257/package.nix b/pkgs/by-name/am/ament-cmake-pep257/package.nix
new file mode 100644
index 000000000000..43e568a9d7a8
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-pep257/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-pep257";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_pep257/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_pep257 to check code against the docstring style conventions in PEP 257";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-pycodestyle/package.nix b/pkgs/by-name/am/ament-cmake-pycodestyle/package.nix
new file mode 100644
index 000000000000..7d35d5ed6763
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-pycodestyle/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-pycodestyle";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_pycodestyle/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_pycodestyle to check code against the style conventions in PEP 8";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-pyflakes/package.nix b/pkgs/by-name/am/ament-cmake-pyflakes/package.nix
new file mode 100644
index 000000000000..1c97fbef51f7
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-pyflakes/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-pyflakes";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_pyflakes/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_pyflakes to check code using pyflakes";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-python-test/package.nix b/pkgs/by-name/am/ament-cmake-python-test/package.nix
index 67b0fa9aa1ac..7eeb759e8f6c 100644
--- a/pkgs/by-name/am/ament-cmake-python-test/package.nix
+++ b/pkgs/by-name/am/ament-cmake-python-test/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doInstallCheck = true;
-  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.doInstallCheck) ];
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck) ];
   installCheckInputs = [ ament-cmake-pytest ];
   installCheckTarget = "test";
 
diff --git a/pkgs/by-name/am/ament-cmake-uncrustify/package.nix b/pkgs/by-name/am/ament-cmake-uncrustify/package.nix
new file mode 100644
index 000000000000..732cf19adab1
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-uncrustify/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-uncrustify";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_uncrustify/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_uncrustify to check code against styleconventions using uncrustify";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-xmllint/package.nix b/pkgs/by-name/am/ament-cmake-xmllint/package.nix
new file mode 100644
index 000000000000..88703a0eafb1
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-xmllint/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-xmllint";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_xmllint/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "CMake API for ament_xmllint to check XML file using xmmlint";
+  };
+})
diff --git a/pkgs/by-name/am/ament-lint-auto/package.nix b/pkgs/by-name/am/ament-lint-auto/package.nix
new file mode 100644
index 000000000000..c0e355095047
--- /dev/null
+++ b/pkgs/by-name/am/ament-lint-auto/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-lint-auto";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_lint_auto";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [ ament-cmake-core ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Auto-magic functions for ease to use of the ament linters in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-lint-common/package.nix b/pkgs/by-name/am/ament-lint-common/package.nix
new file mode 100644
index 000000000000..add3a607bf82
--- /dev/null
+++ b/pkgs/by-name/am/ament-lint-common/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+
+  python3Packages,
+
+  ament-cmake-core,
+  ament-cmake-export-dependencies,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-lint-common";
+  inherit (python3Packages.ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_lint_common/";
+
+  inherit (ament-cmake-core) nativeBuildInputs;
+
+  buildInputs = [
+    ament-cmake-core
+    ament-cmake-export-dependencies
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (python3Packages.ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "List of commonly used linters in the ament build system in CMake";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-clang-format/default.nix b/pkgs/development/python-modules/ament-clang-format/default.nix
new file mode 100644
index 000000000000..756aff8e4946
--- /dev/null
+++ b/pkgs/development/python-modules/ament-clang-format/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  setuptools,
+  pyyaml,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-clang-format";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_clang_format/";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyyaml ];
+
+  pythonImportsCheck = [ "ament_clang_format" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against style conventions using clang-format and generate xUnit test result files";
+    mainProgram = "ament_clang_format";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-clang-tidy/default.nix b/pkgs/development/python-modules/ament-clang-tidy/default.nix
new file mode 100644
index 000000000000..4322c0eeb27c
--- /dev/null
+++ b/pkgs/development/python-modules/ament-clang-tidy/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-clang-tidy";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_clang_tidy/";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyyaml ];
+
+  pythonImportsCheck = [ "ament_clang_tidy" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against style conventions using clang-tidy and generate xUnit test result files";
+    mainProgram = "ament_clang_tidy";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-copyright/default.nix b/pkgs/development/python-modules/ament-copyright/default.nix
new file mode 100644
index 000000000000..1c8794af2884
--- /dev/null
+++ b/pkgs/development/python-modules/ament-copyright/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+
+  ament-flake8,
+  ament-pep257,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ament-copyright";
+  pyproject = true;
+
+  inherit (ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_copyright";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    ament-flake8
+    ament-pep257
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check source files for copyright and license information";
+    mainProgram = "ament_copyright";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-cppcheck/default.nix b/pkgs/development/python-modules/ament-cppcheck/default.nix
new file mode 100644
index 000000000000..3970bf356f3f
--- /dev/null
+++ b/pkgs/development/python-modules/ament-cppcheck/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-cppcheck";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cppcheck/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_cppcheck" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to perform static code analysis on C/C++ code using Cppcheck and generate xUnit test result files";
+    mainProgram = "ament_cppcheck";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-cpplint/default.nix b/pkgs/development/python-modules/ament-cpplint/default.nix
new file mode 100644
index 000000000000..5121a8497d23
--- /dev/null
+++ b/pkgs/development/python-modules/ament-cpplint/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-cpplint";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cpplint/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_cpplint" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against the Google style conventions using cpplint and generate xUnit test result files";
+    mainProgram = "ament_cpplint";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-flake8/default.nix b/pkgs/development/python-modules/ament-flake8/default.nix
new file mode 100644
index 000000000000..4d9554e8a9a8
--- /dev/null
+++ b/pkgs/development/python-modules/ament-flake8/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+
+  flake8,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ament-flake8";
+  pyproject = true;
+
+  inherit (ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_flake8";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ flake8 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code for style and syntax conventions with flake8";
+    mainProgram = "ament_flake8";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-lint-cmake/default.nix b/pkgs/development/python-modules/ament-lint-cmake/default.nix
new file mode 100644
index 000000000000..d2031afaaee2
--- /dev/null
+++ b/pkgs/development/python-modules/ament-lint-cmake/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-lint-cmake";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_lint_cmake/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_lint_cmake" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to lint CMake code using cmakelint and generate xUnit test result files";
+    mainProgram = "ament_lint_cmake";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-lint/default.nix b/pkgs/development/python-modules/ament-lint/default.nix
new file mode 100644
index 000000000000..4ba2b1edd682
--- /dev/null
+++ b/pkgs/development/python-modules/ament-lint/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-lint";
+  version = "0.21.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ament";
+    repo = "ament_lint";
+    tag = finalAttrs.version;
+    hash = "sha256-jarp7+SjaQAigrE9WQ+j6yEKxvkyfDwz+dyWEL6vGwo=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/ament_lint";
+
+  build-system = [ setuptools ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Providing common API for ament linter packages";
+    homepage = "https://github.com/ament/ament_lint";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/python-modules/ament-mypy/default.nix b/pkgs/development/python-modules/ament-mypy/default.nix
new file mode 100644
index 000000000000..3ff15771a633
--- /dev/null
+++ b/pkgs/development/python-modules/ament-mypy/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  mypy,
+
+  ament-lint,
+
+  ament-flake8,
+  ament-xmllint,
+  pytestCheckHook,
+  pytest-mock,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ament-mypy";
+  pyproject = true;
+
+  inherit (ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_mypy";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ mypy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    ament-flake8
+    ament-xmllint
+    pytest-mock
+  ];
+
+  # avoid 'Duplicate module named "ament_mypy"'
+  # because ament_mypy/__init__.py + build/lib/ament_mypy/__init__.py
+  preCheck = ''
+    touch build/AMENT_IGNORE
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Support for mypy static type checking in ament";
+    mainProgram = "ament_mypy";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-pclint/default.nix b/pkgs/development/python-modules/ament-pclint/default.nix
new file mode 100644
index 000000000000..f3627c5f4cfa
--- /dev/null
+++ b/pkgs/development/python-modules/ament-pclint/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-pclint";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_pclint/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_pclint" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to perform static code analysis on C/C++ code using PC-lint and generate xUnit test result files";
+    mainProgram = "ament_pclint";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-pep257/default.nix b/pkgs/development/python-modules/ament-pep257/default.nix
new file mode 100644
index 000000000000..0eae62328f4b
--- /dev/null
+++ b/pkgs/development/python-modules/ament-pep257/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+
+  ament-flake8,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ament-pep257";
+  pyproject = true;
+
+  inherit (ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_pep257";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ ament-flake8 ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against the docstring style conventions in PEP 257 and generate xUnit test result files";
+    mainProgram = "ament_pep257";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-pycodestyle/default.nix b/pkgs/development/python-modules/ament-pycodestyle/default.nix
new file mode 100644
index 000000000000..83af90b7ae2d
--- /dev/null
+++ b/pkgs/development/python-modules/ament-pycodestyle/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-pycodestyle";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_pycodestyle/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_pycodestyle" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against the style conventions in PEP 8 and generate xUnit test result files";
+    mainProgram = "ament_pycodestyle";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-pyflakes/default.nix b/pkgs/development/python-modules/ament-pyflakes/default.nix
new file mode 100644
index 000000000000..3c97a6c22870
--- /dev/null
+++ b/pkgs/development/python-modules/ament-pyflakes/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-pyflakes";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_pyflakes/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_pyflakes" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code using pyflakes and generate xUnit test result files";
+    mainProgram = "ament_pyflakes";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-uncrustify/default.nix b/pkgs/development/python-modules/ament-uncrustify/default.nix
new file mode 100644
index 000000000000..334540a0e829
--- /dev/null
+++ b/pkgs/development/python-modules/ament-uncrustify/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  setuptools,
+
+  ament-lint,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-uncrustify";
+  inherit (ament-lint) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_uncrustify/";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_uncrustify" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check code against style conventions using uncrustify and generate xUnit test result files";
+    mainProgram = "ament_uncrustify";
+  };
+})
diff --git a/pkgs/development/python-modules/ament-xmllint/default.nix b/pkgs/development/python-modules/ament-xmllint/default.nix
new file mode 100644
index 000000000000..e1812cd80b3c
--- /dev/null
+++ b/pkgs/development/python-modules/ament-xmllint/default.nix
@@ -0,0 +1,78 @@
+{
+  buildPythonPackage,
+  setuptools,
+  fetchurl,
+  writeText,
+
+  ament-lint,
+
+  libxml2, # xmllint inside
+
+  ament-copyright,
+  ament-flake8,
+  ament-pep257,
+  pytestCheckHook,
+}:
+let
+  packageFormat2Xsd = fetchurl {
+    url = "http://download.ros.org/schema/package_format2.xsd";
+    hash = "sha256-pzKK8IWbPxWuTwSRLYRqWO3GZk2x5pr/BhsilAwZQwQ=";
+  };
+  packageFormat3Xsd = fetchurl {
+    url = "http://download.ros.org/schema/package_format3.xsd";
+    hash = "sha256-WFIBgJy/jIHsWk19hNgn9Gdt1ipLwKgS2npIXeoq1Do=";
+  };
+
+  rosPackageCatalog = writeText "ros-packages-catalog.xml" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE catalog PUBLIC "-//OASIS//DTD XML Catalogs V1.1//EN" "http://www.oasis-open.org/committees/entity/release/1.1/catalog.dtd">
+    <catalog xmlns="urn:oasis:names:tc:entity:xmlns:xml:catalog">
+      <uri name="http://download.ros.org/schema/package_format2.xsd" uri="${packageFormat2Xsd}"/>
+      <uri name="http://download.ros.org/schema/package_format3.xsd" uri="${packageFormat3Xsd}"/>
+    </catalog>
+  '';
+in
+buildPythonPackage (finalAttrs: {
+  pname = "ament-xmllint";
+  pyproject = true;
+
+  inherit (ament-lint) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_xmllint";
+
+  postPatch = ''
+    substituteInPlace ament_xmllint/main.py --replace-fail \
+      "cmd, cwd=" \
+      "cmd, env={**os.environ, 'XML_CATALOG_FILES': '${rosPackageCatalog}'}, cwd="
+  '';
+
+  build-system = [ setuptools ];
+
+  propagatedNativeBuildInputs = [ libxml2.bin ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    ament-copyright
+    ament-flake8
+    ament-pep257
+  ];
+
+  disabledTests = [ "test_flake8" ]; # line too long because catalog path in patch
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru = { inherit rosPackageCatalog; };
+
+  meta = {
+    inherit (ament-lint.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to check XML files like the package manifest using xmllint and generate xUnit test result files";
+    mainProgram = "ament_xmllint";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4196161c1efb..338b67e96b1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1089,10 +1089,40 @@ self: super: with self; {
     }
   );
 
+  ament-clang-format = callPackage ../development/python-modules/ament-clang-format { };
+
+  ament-clang-tidy = callPackage ../development/python-modules/ament-clang-tidy { };
+
+  ament-copyright = callPackage ../development/python-modules/ament-copyright { };
+
+  ament-cppcheck = callPackage ../development/python-modules/ament-cppcheck { };
+
+  ament-cpplint = callPackage ../development/python-modules/ament-cpplint { };
+
+  ament-flake8 = callPackage ../development/python-modules/ament-flake8 { };
+
   ament-index-python = callPackage ../development/python-modules/ament-index-python { };
 
+  ament-lint = callPackage ../development/python-modules/ament-lint { };
+
+  ament-lint-cmake = callPackage ../development/python-modules/ament-lint-cmake { };
+
+  ament-mypy = callPackage ../development/python-modules/ament-mypy { };
+
   ament-package = callPackage ../development/python-modules/ament-package { };
 
+  ament-pclint = callPackage ../development/python-modules/ament-pclint { };
+
+  ament-pep257 = callPackage ../development/python-modules/ament-pep257 { };
+
+  ament-pycodestyle = callPackage ../development/python-modules/ament-pycodestyle { };
+
+  ament-pyflakes = callPackage ../development/python-modules/ament-pyflakes { };
+
+  ament-uncrustify = callPackage ../development/python-modules/ament-uncrustify { };
+
+  ament-xmllint = callPackage ../development/python-modules/ament-xmllint { };
+
   amplitude-analytics = callPackage ../development/python-modules/amplitude-analytics { };
 
   amply = callPackage ../development/python-modules/amply { };
