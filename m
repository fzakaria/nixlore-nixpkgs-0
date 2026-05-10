From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toppra: init at 0.6.9
Date: Sun, 10 May 2026 10:41:15 +0000
Message-ID: <518648.patch.9f6997fd985a@nixpkgs.nixlore.dev>
In-Reply-To: <518648@nixpkgs.nixlore.dev>
References: <518648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518648/commits/9f6997fd985ac2ef5a1d319cf2987bac4d0e20d4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toppra/package.nix            | 86 +++++++++++++++++++
 .../python-modules/toppra/default.nix         | 42 +++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/to/toppra/package.nix
 create mode 100644 pkgs/development/python-modules/toppra/default.nix

diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
new file mode 100644
index 000000000000..77a40669c4e3
--- /dev/null
+++ b/pkgs/by-name/to/toppra/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
+  python3Packages,
+
+  # buildInputs
+  eigen,
+  glpk,
+  msgpack-cxx,
+  pinocchio,
+  qpoases,
+
+  # checkInputs
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "toppra";
+  version = "0.6.9";
+
+  src = fetchFromGitHub {
+    owner = "hungpham2511";
+    repo = "toppra";
+    tag = finalAttrs.version;
+    hash = "sha256-MD3m8vLLW3AUXXp5z5i8svEkvXMtDZH5kRDHhgHd4po=";
+  };
+
+  sourceRoot = "source/cpp";
+
+  # fix ld: cannot open output file
+  # /build/source/toppra/toppra/cpp/toppra_int.cpython-313-x86_64-linux-gnu.so:
+  # No such file or directory
+  postPatch = ''
+    substituteInPlace bindings/CMakeLists.txt --replace-fail \
+      "LIBRARY_OUTPUT_DIRECTORY $""{TOPPRA_PYTHON_SOURCE_DIR}" \
+      "LIBRARY_OUTPUT_DIRECTORY $""{CMAKE_CURRENT_BINARY_DIR}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3Packages.pybind11
+  ];
+
+  buildInputs = [
+    python3Packages.boost
+    eigen
+    glpk
+    msgpack-cxx
+    pinocchio
+    qpoases
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_WITH_PINOCCHIO" true)
+    (lib.cmakeBool "BUILD_WITH_PINOCCHIO_PYTHON" true)
+    (lib.cmakeBool "BUILD_WITH_qpOASES" true)
+    (lib.cmakeBool "BUILD_WITH_GLPK" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "OPT_MSGPACK" true)
+    (lib.cmakeBool "PYTHON_BINDINGS" true)
+    (lib.cmakeFeature "PYTHON_VERSION" (lib.versions.majorMinor python3Packages.python.version))
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Robotic motion planning library";
+    homepage = "https://github.com/hungpham2511/toppra";
+    changelog = "https://github.com/hungpham2511/toppra/blob/${finalAttrs.src.tag}/HISTORY.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/python-modules/toppra/default.nix b/pkgs/development/python-modules/toppra/default.nix
new file mode 100644
index 000000000000..1021ed5aaac7
--- /dev/null
+++ b/pkgs/development/python-modules/toppra/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  cython,
+  setuptools,
+  numpy,
+  matplotlib,
+  scipy,
+  pkgs,
+}:
+buildPythonPackage (finalAttrs: {
+  inherit (pkgs.toppra) pname version src;
+
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    matplotlib
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "toppra"
+  ];
+
+  meta = {
+    inherit (pkgs.toppra.meta)
+      changelog
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..ef597f280781 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19609,6 +19609,8 @@ self: super: with self; {
 
   toposort = callPackage ../development/python-modules/toposort { };
 
+  toppra = callPackage ../development/python-modules/toppra { };
+
   toptica-lasersdk = callPackage ../development/python-modules/toptica-lasersdk { };
 
   torch = callPackage ../development/python-modules/torch/source { };
