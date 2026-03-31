From: "ConstantConstantin" <paul.hertel@aol.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.derivative: init at 0.6.3
Date: Tue, 31 Mar 2026 17:43:39 +0000
Message-ID: <505410.patch.ffb60950ded2@nixpkgs.nixlore.dev>
In-Reply-To: <505410@nixpkgs.nixlore.dev>
References: <505410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505410/commits/ffb60950ded2883d2bd4068234f8aa1c54f64d1a
X-GitHub-Login: ConstantConstantin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library for numerical differentiation of noisy data.

Fetched from GitHub since PyPI source does not contain tests.
---
 .../python-modules/derivative/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/derivative/default.nix

diff --git a/pkgs/development/python-modules/derivative/default.nix b/pkgs/development/python-modules/derivative/default.nix
new file mode 100644
index 000000000000..9079b9aeda13
--- /dev/null
+++ b/pkgs/development/python-modules/derivative/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  numpy,
+  scipy,
+  scikit-learn,
+  spectral-derivatives,
+  importlib-metadata,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "derivative";
+  version = "0.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andgoldschmidt";
+    repo = "derivative";
+    tag = "v${version}";
+    hash = "sha256-vsN1zlD9x0CEOtRIwr/DrtkV+OjiyrI8QL9Z8pB3wrY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    numpy
+    scipy
+    scikit-learn
+    spectral-derivatives
+    importlib-metadata
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Numerical differentiation of noisy time series data";
+    license = lib.licenses.mit;
+    homepage = "https://derivative.readthedocs.io/en/latest/";
+    maintainers = with lib.maintainers; [ conny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71d5586068b7..04ea44722856 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3840,6 +3840,8 @@ self: super: with self; {
 
   depyf = callPackage ../development/python-modules/depyf { };
 
+  derivative = callPackage ../development/python-modules/derivative { };
+
   derpconf = callPackage ../development/python-modules/derpconf { };
 
   desktop-entry-lib = callPackage ../development/python-modules/desktop-entry-lib { };
