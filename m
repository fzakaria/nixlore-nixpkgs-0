From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] python3Packages.py7zr: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:57 +0000
Message-ID: <482889.patch.173d8a7d5280@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/173d8a7d52806626ace47f7568b581afffb8a3cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py7zr/package.nix             |  5 ++
 pkgs/by-name/py/py7zr/unwrapped.nix           | 88 +++++++++++++++++++
 .../python-modules/py7zr/default.nix          | 88 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 94 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/py/py7zr/package.nix
 create mode 100644 pkgs/by-name/py/py7zr/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/py7zr/default.nix

diff --git a/pkgs/by-name/py/py7zr/package.nix b/pkgs/by-name/py/py7zr/package.nix
new file mode 100644
index 000000000000..8eba72424f27
--- /dev/null
+++ b/pkgs/by-name/py/py7zr/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.py7zr
diff --git a/pkgs/by-name/py/py7zr/unwrapped.nix b/pkgs/by-name/py/py7zr/unwrapped.nix
new file mode 100644
index 000000000000..4c3ab83bdd40
--- /dev/null
+++ b/pkgs/by-name/py/py7zr/unwrapped.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  brotli,
+  inflate64,
+  multivolumefile,
+  psutil,
+  pybcj,
+  pycryptodomex,
+  pyppmd,
+  pyzstd,
+  texttable,
+  py-cpuinfo,
+  pytest-benchmark,
+  pytest-httpserver,
+  pytest-remotedata,
+  pytest-timeout,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "py7zr";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "miurahr";
+    repo = "py7zr";
+    tag = "v${version}";
+    hash = "sha256-lWZni9yhS5otWL1cyi8qZx2JLExbDiTPTadKKnDB2Ds=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    brotli
+    inflate64
+    multivolumefile
+    psutil
+    pybcj
+    pycryptodomex
+    pyppmd
+    pyzstd
+    texttable
+  ];
+
+  pythonRelaxDeps = [
+    "pyppmd"
+    "pybcj"
+    "inflate64"
+  ];
+
+  nativeCheckInputs = [
+    py-cpuinfo
+    pytest-benchmark
+    pytest-httpserver
+    pytest-remotedata
+    pytest-timeout
+    pytestCheckHook
+    requests
+  ];
+
+  pytestFlags = [ "--benchmark-disable" ];
+
+  pythonImportsCheck = [
+    "py7zr"
+  ];
+
+  meta = {
+    description = "7zip in Python 3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
+    homepage = "https://github.com/miurahr/py7zr";
+    changelog = "https://github.com/miurahr/py7zr/blob/v${version}/docs/Changelog.rst#v${
+      builtins.replaceStrings [ "." ] [ "" ] version
+    }";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      pitkling
+      PopeRigby
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
deleted file mode 100644
index 4c3ab83bdd40..000000000000
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  setuptools-scm,
-  brotli,
-  inflate64,
-  multivolumefile,
-  psutil,
-  pybcj,
-  pycryptodomex,
-  pyppmd,
-  pyzstd,
-  texttable,
-  py-cpuinfo,
-  pytest-benchmark,
-  pytest-httpserver,
-  pytest-remotedata,
-  pytest-timeout,
-  pytestCheckHook,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "py7zr";
-  version = "1.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "miurahr";
-    repo = "py7zr";
-    tag = "v${version}";
-    hash = "sha256-lWZni9yhS5otWL1cyi8qZx2JLExbDiTPTadKKnDB2Ds=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    brotli
-    inflate64
-    multivolumefile
-    psutil
-    pybcj
-    pycryptodomex
-    pyppmd
-    pyzstd
-    texttable
-  ];
-
-  pythonRelaxDeps = [
-    "pyppmd"
-    "pybcj"
-    "inflate64"
-  ];
-
-  nativeCheckInputs = [
-    py-cpuinfo
-    pytest-benchmark
-    pytest-httpserver
-    pytest-remotedata
-    pytest-timeout
-    pytestCheckHook
-    requests
-  ];
-
-  pytestFlags = [ "--benchmark-disable" ];
-
-  pythonImportsCheck = [
-    "py7zr"
-  ];
-
-  meta = {
-    description = "7zip in Python 3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
-    homepage = "https://github.com/miurahr/py7zr";
-    changelog = "https://github.com/miurahr/py7zr/blob/v${version}/docs/Changelog.rst#v${
-      builtins.replaceStrings [ "." ] [ "" ] version
-    }";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      pitkling
-      PopeRigby
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5dfd1acc19a..317d3bfe62e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1013,8 +1013,6 @@ with pkgs;
     withUsdView = true;
   };
 
-  py7zr = with python3Packages; toPythonApplication py7zr;
-
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb30ae01ddcc..422c66077c64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13184,7 +13184,7 @@ self: super: with self; {
 
   py65 = callPackage ../by-name/py/py65/unwrapped.nix { };
 
-  py7zr = callPackage ../development/python-modules/py7zr { };
+  py7zr = callPackage ../by-name/py/py7zr/unwrapped.nix { };
 
   pyabpoa = toPythonModule (
     pkgs.abpoa.override {
