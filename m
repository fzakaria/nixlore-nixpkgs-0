From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libtfr: init at 2.1.9
Date: Tue, 15 Jul 2025 02:46:54 +0000
Message-ID: <425278.patch.13ae490f3243@nixpkgs.nixlore.dev>
In-Reply-To: <425278@nixpkgs.nixlore.dev>
References: <425278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425278/commits/13ae490f3243c25c883382e934922df24aa550b3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libtfr/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/libtfr/default.nix

diff --git a/pkgs/development/python-modules/libtfr/default.nix b/pkgs/development/python-modules/libtfr/default.nix
new file mode 100644
index 000000000000..4a66aa6b71ea
--- /dev/null
+++ b/pkgs/development/python-modules/libtfr/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+  pkg-config,
+  cython,
+  pkgconfig,
+
+  # Dependencies
+  numpy,
+  fftw,
+  lapack,
+
+  # Check
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "libtfr";
+  version = "2.1.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GxRjkQ6ng2wNONRit8ZsCwWsVlXy//7taeU6np/5aU0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cython
+  ];
+
+  buildInputs = [
+    fftw
+    lapack
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    pkgconfig
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "libtfr" ];
+
+  meta = {
+    description = "fast multitaper conventional and reassignment spectrograms";
+    homepage = "https://melizalab.github.io/libtfr/";
+    downloadPage = "https://github.com/melizalab/libtfr";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      RossSmyth
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aa1ac9f8bfd..cad55638c8b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8190,6 +8190,8 @@ self: super: with self; {
 
   libsupermesh = callPackage ../development/python-modules/libsupermesh { };
 
+  libtfr = callPackage ../development/python-modules/libtfr { };
+
   libthumbor = callPackage ../development/python-modules/libthumbor { };
 
   libtmux = callPackage ../development/python-modules/libtmux { };
