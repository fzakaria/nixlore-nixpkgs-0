From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dmsuite: init at 0.3.0
Date: Thu, 17 Jul 2025 19:05:24 +0000
Message-ID: <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
In-Reply-To: <426180@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180/commits/126b37d7a3793ba77461fdb2d19933a074a46510
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 .../python-modules/dmsuite/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/dmsuite/default.nix

diff --git a/pkgs/development/python-modules/dmsuite/default.nix b/pkgs/development/python-modules/dmsuite/default.nix
new file mode 100644
index 000000000000..3c7cf92a9bee
--- /dev/null
+++ b/pkgs/development/python-modules/dmsuite/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "dmsuite";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IqLsHkGNgPz2yZm0QMyMMo6Mr2RsU2DPGxYpoNwC3fs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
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
+  # Slight precision error probably due to different BLAS backend on Darwin
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    "test_cheb_scaled"
+  ];
+
+  pythonImportsCheck = [ "dmsuite" ];
+
+  meta = {
+    description = "Scientific library providing a collection of spectral collocation differentiation matrices";
+    homepage = "https://github.com/labrosse/dmsuite";
+    changelog = "https://github.com/labrosse/dmsuite/releases/tag/v${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ loicreynier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..329b0a37a9c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4152,6 +4152,8 @@ self: super: with self; {
 
   dmgbuild = callPackage ../development/python-modules/dmgbuild { };
 
+  dmsuite = callPackage ../development/python-modules/dmsuite { };
+
   dmt-core = callPackage ../development/python-modules/dmt-core { };
 
   dnachisel = callPackage ../development/python-modules/dnachisel { };
