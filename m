From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ament-cmake: init at 2.9.3
Date: Wed, 06 May 2026 22:03:39 +0000
Message-ID: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
In-Reply-To: <517456@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456/commits/b506b5e1477a0e86078695d9e9c67daba9914b90
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ament-cmake-auto/package.nix  | 59 +++++++++++++++++++
 pkgs/by-name/am/ament-cmake-core/package.nix  | 44 ++++++++++++++
 .../package.nix                               | 28 +++++++++
 .../package.nix                               | 28 +++++++++
 .../package.nix                               | 28 +++++++++
 .../ament-cmake-export-libraries/package.nix  | 28 +++++++++
 .../ament-cmake-export-link-flags/package.nix | 28 +++++++++
 .../am/ament-cmake-export-targets/package.nix | 28 +++++++++
 .../am/ament-cmake-gen-version-h/package.nix  | 38 ++++++++++++
 pkgs/by-name/am/ament-cmake-gmock/package.nix | 28 +++++++++
 .../ament-cmake-google-benchmark/package.nix  | 38 ++++++++++++
 pkgs/by-name/am/ament-cmake-gtest/package.nix | 30 ++++++++++
 .../package.nix                               | 28 +++++++++
 .../am/ament-cmake-libraries/package.nix      | 30 ++++++++++
 .../by-name/am/ament-cmake-pytest/package.nix | 35 +++++++++++
 .../am/ament-cmake-python-test/package.nix    | 36 +++++++++++
 .../by-name/am/ament-cmake-python/package.nix | 28 +++++++++
 .../package.nix                               | 28 +++++++++
 pkgs/by-name/am/ament-cmake-test/package.nix  | 36 +++++++++++
 .../am/ament-cmake-vendor-package/package.nix | 35 +++++++++++
 .../am/ament-cmake-version/package.nix        | 28 +++++++++
 pkgs/by-name/am/ament-cmake/package.nix       | 29 +++++++++
 22 files changed, 718 insertions(+)
 create mode 100644 pkgs/by-name/am/ament-cmake-auto/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-core/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-definitions/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-dependencies/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-include-directories/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-libraries/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-link-flags/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-export-targets/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-gen-version-h/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-gmock/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-google-benchmark/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-gtest/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-include-directories/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-libraries/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-pytest/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-python-test/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-python/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-target-dependencies/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-test/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-vendor-package/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake-version/package.nix
 create mode 100644 pkgs/by-name/am/ament-cmake/package.nix

diff --git a/pkgs/by-name/am/ament-cmake-auto/package.nix b/pkgs/by-name/am/ament-cmake-auto/package.nix
new file mode 100644
index 000000000000..22955f9e7b39
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-auto/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  ament-cmake-core,
+
+  ament-cmake,
+  ament-cmake-export-definitions,
+  ament-cmake-export-include-directories,
+  ament-cmake-export-libraries,
+  ament-cmake-export-link-flags,
+  ament-cmake-export-targets,
+  ament-cmake-gen-version-h,
+  ament-cmake-gmock,
+  ament-cmake-gtest,
+  ament-cmake-include-directories,
+  ament-cmake-libraries,
+  ament-cmake-python,
+  ament-cmake-target-dependencies,
+  ament-cmake-test,
+  ament-cmake-version,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-auto";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_auto";
+
+  propagatedBuildInputs = [
+    ament-cmake
+    ament-cmake-core
+    ament-cmake-export-definitions
+    ament-cmake-export-include-directories
+    ament-cmake-export-libraries
+    ament-cmake-export-link-flags
+    ament-cmake-export-targets
+    ament-cmake-gen-version-h
+    ament-cmake-gmock
+    ament-cmake-gtest
+    ament-cmake-include-directories
+    ament-cmake-libraries
+    ament-cmake-python
+    ament-cmake-target-dependencies
+    ament-cmake-test
+    ament-cmake-version
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Auto-magic functions for ease to use of the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-core/package.nix b/pkgs/by-name/am/ament-cmake-core/package.nix
new file mode 100644
index 000000000000..ced5afb37fbb
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-core/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+
+let
+  python = python3.withPackages (ps: [
+    ps.ament-package
+    ps.catkin-pkg
+    ps.setuptools
+  ]);
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-core";
+  version = "2.9.3";
+
+  src = fetchFromGitHub {
+    owner = "ament";
+    repo = "ament_cmake";
+    tag = finalAttrs.version;
+    hash = "sha256-1jOTyulEZq/YFOXNkwv8EZx4JR3ilJvtp+qcMMl2Lpg=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_core";
+
+  nativeBuildInputs = [
+    cmake
+    python
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Core of the ament buildsystem in CMake";
+    homepage = "https://github.com/ament/ament_cmake";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-definitions/package.nix b/pkgs/by-name/am/ament-cmake-export-definitions/package.nix
new file mode 100644
index 000000000000..07199b228798
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-definitions/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-definitions";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_definitions";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export definitions to downstream packages in the ament buildsystem";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-dependencies/package.nix b/pkgs/by-name/am/ament-cmake-export-dependencies/package.nix
new file mode 100644
index 000000000000..6cf65ada5f01
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-dependencies/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-dependencies";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_dependencies";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export dependencies to downstream packages in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-include-directories/package.nix b/pkgs/by-name/am/ament-cmake-export-include-directories/package.nix
new file mode 100644
index 000000000000..7722cde10e05
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-include-directories/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-include-directories";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_include_directories";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export include directories to downstream packages in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-libraries/package.nix b/pkgs/by-name/am/ament-cmake-export-libraries/package.nix
new file mode 100644
index 000000000000..529a9854baf9
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-libraries/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-libraries";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_libraries";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export libraries to downstream packages in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-link-flags/package.nix b/pkgs/by-name/am/ament-cmake-export-link-flags/package.nix
new file mode 100644
index 000000000000..9d5c6fc2099e
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-link-flags/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-link-flags";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_link_flags";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export link flags to downstream packages in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-export-targets/package.nix b/pkgs/by-name/am/ament-cmake-export-targets/package.nix
new file mode 100644
index 000000000000..9770672cc674
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-export-targets/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-export-targets";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_export_targets";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to export targets to downstream packages in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-gen-version-h/package.nix b/pkgs/by-name/am/ament-cmake-gen-version-h/package.nix
new file mode 100644
index 000000000000..44c876adeaaf
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-gen-version-h/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  ament-cmake-core,
+
+  ament-cmake-gtest,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-gen-version-h";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_gen_version_h";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    ament-cmake-gtest
+    ament-cmake-test
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Generate a C header containing the version number of the package";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-gmock/package.nix b/pkgs/by-name/am/ament-cmake-gmock/package.nix
new file mode 100644
index 000000000000..13d7b4015514
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-gmock/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-gmock";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_gmock";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to add Google mock-based tests in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-google-benchmark/package.nix b/pkgs/by-name/am/ament-cmake-google-benchmark/package.nix
new file mode 100644
index 000000000000..ed75e774b3e3
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-google-benchmark/package.nix
@@ -0,0 +1,38 @@
+{
+  python3Packages,
+  ament-cmake-core,
+
+  ament-cmake-export-dependencies,
+  ament-cmake-python,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ament-cmake-google-benchmark";
+  pyproject = false; # cmake
+
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_google_benchmark";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    ament-cmake-export-dependencies
+    ament-cmake-python
+  ];
+
+  nativeCheckInputs = [ python3Packages.pythonImportsCheckHook ];
+  pythonImportsCheck = [ "ament_cmake_google_benchmark" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to add Google Benchmark tests in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-gtest/package.nix b/pkgs/by-name/am/ament-cmake-gtest/package.nix
new file mode 100644
index 000000000000..2c289896dcea
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-gtest/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  ament-cmake-core,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-gtest";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_gtest";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    gtest
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to add gtest-based tests in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-include-directories/package.nix b/pkgs/by-name/am/ament-cmake-include-directories/package.nix
new file mode 100644
index 000000000000..1a716252b90c
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-include-directories/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-include-directories";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_include_directories";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Functionality to order include directories according to a chain of prefixes in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-libraries/package.nix b/pkgs/by-name/am/ament-cmake-libraries/package.nix
new file mode 100644
index 000000000000..4384028aa312
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-libraries/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-libraries";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_libraries";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Functionality to deduplicate libraries in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-pytest/package.nix b/pkgs/by-name/am/ament-cmake-pytest/package.nix
new file mode 100644
index 000000000000..6878ce69d22c
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-pytest/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  ament-cmake-core,
+
+  ament-cmake-test,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-pytest";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_pytest";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    ament-cmake-test
+    python3Packages.pytest
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to run Python tests using pytest in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-python-test/package.nix b/pkgs/by-name/am/ament-cmake-python-test/package.nix
new file mode 100644
index 000000000000..67b0fa9aa1ac
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-python-test/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  ament-cmake-core,
+
+  ament-cmake-pytest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-python-test";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_python_test";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  doInstallCheck = true;
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.doInstallCheck) ];
+  installCheckInputs = [ ament-cmake-pytest ];
+  installCheckTarget = "test";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Test package for ament_cmake_python";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-python/package.nix b/pkgs/by-name/am/ament-cmake-python/package.nix
new file mode 100644
index 000000000000..d8af6967a694
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-python/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-python";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_python";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to use Python in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-target-dependencies/package.nix b/pkgs/by-name/am/ament-cmake-target-dependencies/package.nix
new file mode 100644
index 000000000000..633061118b41
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-target-dependencies/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-target-dependencies";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_target_dependencies";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to add definitions, include directories and libraries of a package to a target in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-test/package.nix b/pkgs/by-name/am/ament-cmake-test/package.nix
new file mode 100644
index 000000000000..f4e3bed9403f
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-test/package.nix
@@ -0,0 +1,36 @@
+{
+  python3Packages,
+  ament-cmake-core,
+
+  ament-cmake-python,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ament-cmake-test";
+  pyproject = false; # cmake
+
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_test";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    ament-cmake-python
+  ];
+
+  nativeCheckInputs = [ python3Packages.pythonImportsCheckHook ];
+  pythonImportsCheck = [ "ament_cmake_test" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to add tests in the ament buildsystem in CMake";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-vendor-package/package.nix b/pkgs/by-name/am/ament-cmake-vendor-package/package.nix
new file mode 100644
index 000000000000..c1c1b42e5766
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-vendor-package/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  ament-cmake-core,
+
+  ament-cmake-export-dependencies,
+  ament-cmake-test,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-vendor-package";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_vendor_package";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    ament-cmake-export-dependencies
+  ];
+
+  doCheck = true;
+  checkInputs = [ ament-cmake-test ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Macros for maintaining a 'vendor' package";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake-version/package.nix b/pkgs/by-name/am/ament-cmake-version/package.nix
new file mode 100644
index 000000000000..bf88697e7740
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-version/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  ament-cmake-core,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-version";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake_version";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Ability to override the exported package version in the ament buildsystem";
+  };
+})
diff --git a/pkgs/by-name/am/ament-cmake/package.nix b/pkgs/by-name/am/ament-cmake/package.nix
new file mode 100644
index 000000000000..3a1d21ba5fec
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  ament-cmake-core,
+  ament-cmake-export-dependencies,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake";
+  inherit (ament-cmake-core) version src nativeBuildInputs;
+
+  sourceRoot = "${finalAttrs.src.name}/ament_cmake";
+
+  propagatedBuildInputs = [
+    ament-cmake-core
+    ament-cmake-export-dependencies
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (ament-cmake-core.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "The entry point package for the ament buildsystem in CMake";
+  };
+})
