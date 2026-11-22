From: "Paul Harvey" <github@harvest316.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.libzim: init at 3.13.1
Date: Sun, 22 Nov 2026 02:54:26 +0000
Message-ID: <591568.patch.c7aefa274199@nixpkgs.nixlore.dev>
In-Reply-To: <591568@nixpkgs.nixlore.dev>
References: <591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591568/commits/c7aefa2741992514e5ad3d895f679446db444300
X-GitHub-Login: harvest316
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/libzim/default.nix         | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/libzim/default.nix

diff --git a/pkgs/development/python-modules/libzim/default.nix b/pkgs/development/python-modules/libzim/default.nix
new file mode 100644
index 000000000000..4608431066c4
--- /dev/null
+++ b/pkgs/development/python-modules/libzim/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  cython,
+  pkg-config,
+  libzim,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libzim";
+  version = "3.13.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Rt2A5d6hTxT13OqBNZifIw5Hc6jLJv1jL7d1bFObZRY=";
+  };
+
+  # Upstream pins exact build tool versions and by default downloads a prebuilt
+  # libzim. Build against the system one instead; ctypes.util.find_library
+  # cannot locate it in the sandbox, so hand setup.py the store path.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools == 84.0.0"' '"setuptools"' \
+      --replace-fail '"wheel == 0.48.0"' '"wheel"' \
+      --replace-fail '"cython == 3.3.0"' '"cython"'
+    substituteInPlace setup.py \
+      --replace-fail 'find_library("zim") or ""' '"${lib.getLib libzim}/lib/libzim.so"'
+  '';
+
+  env.USE_SYSTEM_LIBZIM = "1";
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libzim ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # These tests download sample ZIM files from GitHub.
+  disabledTestPaths = [ "tests/test_libzim_reader.py" ];
+
+  pythonImportsCheck = [
+    "libzim"
+    "libzim.reader"
+    "libzim.search"
+    "libzim.writer"
+  ];
+
+  meta = {
+    description = "Python bindings for libzim, the reference implementation of the ZIM file format";
+    homepage = "https://github.com/openzim/python-libzim";
+    changelog = "https://github.com/openzim/python-libzim/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ harvest316 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03a621b44b03..e97cd1604973 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10014,6 +10014,8 @@ self: super: with self; {
 
   libzfs = callPackage ../development/python-modules/libzfs { };
 
+  libzim = callPackage ../development/python-modules/libzim { inherit (pkgs) libzim; };
+
   liccheck = callPackage ../development/python-modules/liccheck { };
 
   license-expression = callPackage ../development/python-modules/license-expression { };
