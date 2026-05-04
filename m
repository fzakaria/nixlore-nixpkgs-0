From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygrib: init at 2.1.8
Date: Mon, 04 May 2026 23:21:56 +0000
Message-ID: <516677.patch.cbc6c9a37570@nixpkgs.nixlore.dev>
In-Reply-To: <516677@nixpkgs.nixlore.dev>
References: <516677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516677/commits/cbc6c9a3757033af2346df20d98d9cacf90a851c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygrib/default.nix         | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygrib/default.nix

diff --git a/pkgs/development/python-modules/pygrib/default.nix b/pkgs/development/python-modules/pygrib/default.nix
new file mode 100644
index 000000000000..b335e3df47bf
--- /dev/null
+++ b/pkgs/development/python-modules/pygrib/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  numpy,
+  setuptools,
+
+  # buildInputs
+  eccodes,
+
+  # dependencies
+  packaging,
+  pyproj,
+
+  # tests
+  cartopy,
+  matplotlib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pygrib";
+  version = "2.1.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jswhit";
+    repo = "pygrib";
+    tag = "v${finalAttrs.version}rel";
+    hash = "sha256-29Z81JbQgsmkmtEhf+udcnRrv3wS87Wuk3VK1EUKgSY=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  buildInputs = [
+    eccodes
+  ];
+
+  dependencies = [
+    numpy
+    packaging
+    pyproj
+  ];
+
+  pythonImportsCheck = [ "pygrib" ];
+
+  nativeCheckInputs = [
+    cartopy
+    matplotlib
+    pytestCheckHook
+  ];
+
+  # Tests look for test data in ../sampledata
+  preCheck = ''
+    cd test
+  ''
+  # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export MPLBACKEND="Agg"
+  '';
+
+  disabledTestPaths = [
+    # Require unpackaged pyspharm
+    "test_spectral.py"
+
+    # SyntaxError: source code string cannot contain null bytes
+    "baseline_images/test_reduced_gg.py"
+  ];
+
+  meta = {
+    description = "Python interface for reading and writing GRIB data";
+    homepage = "https://github.com/jswhit/pygrib";
+    changelog = "https://github.com/jswhit/pygrib/blob/${finalAttrs.src.tag}/Changelog";
+    license = with lib.licenses; [
+      asl20
+      bsd2
+      mit
+    ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8c67879d742..a6622e0c36f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15031,6 +15031,8 @@ self: super: with self; {
 
   pygreat = callPackage ../development/python-modules/pygreat { };
 
+  pygrib = callPackage ../development/python-modules/pygrib { };
+
   pygrok = callPackage ../development/python-modules/pygrok { };
 
   pygsl = callPackage ../development/python-modules/pygsl { inherit (pkgs) gsl swig; };
