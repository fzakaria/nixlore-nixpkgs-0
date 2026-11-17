From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.scikit-umfpack: init at 0.4.2
Date: Tue, 17 Nov 2026 11:13:50 +0000
Message-ID: <589464.patch.ac872d7fccc3@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/ac872d7fccc3bcd0abc35a80891cbbc243ef4c33
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/scikit-umfpack/default.nix | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-umfpack/default.nix

diff --git a/pkgs/development/python-modules/scikit-umfpack/default.nix b/pkgs/development/python-modules/scikit-umfpack/default.nix
new file mode 100644
index 000000000000..f0fb9fafd9ca
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-umfpack/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  meson-python,
+  ninja,
+  numpy,
+  openblas,
+  pkg-config,
+  pytestCheckHook,
+  scipy,
+  suitesparse,
+  swig,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scikit-umfpack";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scikit-umfpack";
+    repo = "scikit-umfpack";
+    tag = finalAttrs.version;
+    hash = "sha256-Y9EM2ktdwJaVEi+Zbc4fCfwoG6Ne9zgNWXanHQDHcKk=";
+  };
+
+  build-system = [
+    meson-python
+    ninja
+    numpy
+    pkg-config
+    swig
+  ];
+
+  buildInputs = [
+    openblas
+    suitesparse
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Avoid importing from uncompiled in-tree directory during tests
+  preCheck = "rm -rf scikits";
+
+  pytestFlags = [
+    "--pyargs"
+    "scikits.umfpack"
+  ];
+
+  pythonImportsCheck = [
+    "scikits.umfpack"
+  ];
+
+  meta = {
+    description = "Python interface to UMFPACK sparse direct solver";
+    homepage = "https://scikit-umfpack.github.io/scikit-umfpack";
+    downloadPage = "https://github.com/scikit-umfpack/scikit-umfpack";
+    license = lib.licenses.bsd3;
+    # dependency packaged for emerge
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c9d8512817a..f6d97e1ca600 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19056,6 +19056,8 @@ self: super: with self; {
 
   scikit-tda = callPackage ../development/python-modules/scikit-tda { };
 
+  scikit-umfpack = callPackage ../development/python-modules/scikit-umfpack { };
+
   scikits-odes = callPackage ../development/python-modules/scikits-odes { };
 
   scikits-odes-core = callPackage ../development/python-modules/scikits-odes-core { };
