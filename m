From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.qiskit-algorithms: init at 0.4.0
Date: Tue, 06 Oct 2026 23:23:47 +0000
Message-ID: <571099.patch.326d6af9fff2@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/326d6af9fff27fd2d2b7a35197069bfafbaa61d4
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qiskit-algorithms/default.nix             | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/qiskit-algorithms/default.nix

diff --git a/pkgs/development/python-modules/qiskit-algorithms/default.nix b/pkgs/development/python-modules/qiskit-algorithms/default.nix
new file mode 100644
index 000000000000..643315f244d4
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit-algorithms/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build
+  setuptools,
+
+  # runtime dependencies
+  numpy,
+  scipy,
+  qiskit,
+  # test dependencies
+  pytestCheckHook,
+  ddt,
+  rustworkx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "qiskit-algorithms";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qiskit-community";
+    repo = "qiskit-algorithms";
+    tag = finalAttrs.version;
+    hash = "sha256-qQ8UID43tc6ODUyocas12cbXEsVdP7/q4s/fkYrP4fc=";
+  };
+
+  patches = [
+    # Backport upstream's TrotterQRTE fix for Qiskit >= 2.2, including its regression test.
+    # https://github.com/qiskit-community/qiskit-algorithms/pull/252
+    (fetchpatch {
+      url = "https://github.com/qiskit-community/qiskit-algorithms/commit/6700f3cde8fe7e170e515b544b9b284a50a43af4.patch";
+      includes = [
+        "qiskit_algorithms/time_evolvers/trotterization/trotter_qrte.py"
+        "test/time_evolvers/test_trotter_qrte.py"
+      ];
+      hash = "sha256-jI67U3Zc+I+XuQ8z+4SQV2Z/jmwW8hb+QqU/amhHEOM=";
+    })
+    # Backport the optimizer fix from upstream's Python 3.14 support change.
+    # https://github.com/qiskit-community/qiskit-algorithms/pull/268
+    (fetchpatch {
+      url = "https://github.com/qiskit-community/qiskit-algorithms/commit/2ed82f6cde90fda6f750089cf6f0f8086e87aed8.patch";
+      includes = [ "qiskit_algorithms/optimizers/p_bfgs.py" ];
+      hash = "sha256-94cw80Mb1uC8WJtvmjnE44ysCPxoyhPgGBnSQOQt4dg=";
+    })
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    qiskit
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ddt
+    rustworkx
+  ];
+
+  pythonImportsCheck = [
+    "qiskit_algorithms"
+  ];
+
+  meta = {
+    description = "Library of quantum algorithms for Qiskit";
+    homepage = "https://github.com/qiskit-community/qiskit-algorithms";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ chemonke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63213ca0265..540686519ccb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17752,6 +17752,8 @@ self: super: with self; {
 
   qiskit-aer = callPackage ../development/python-modules/qiskit-aer { };
 
+  qiskit-algorithms = callPackage ../development/python-modules/qiskit-algorithms { };
+
   qiskit-finance = callPackage ../development/python-modules/qiskit-finance { };
 
   qiskit-machine-learning = callPackage ../development/python-modules/qiskit-machine-learning { };
