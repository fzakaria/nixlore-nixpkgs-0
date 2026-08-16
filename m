From: "rdk31" <git@rdk31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mrcfile: init at 1.5.4
Date: Sun, 16 Aug 2026 14:17:59 +0000
Message-ID: <553335.patch.b3c2acebc4e1@nixpkgs.nixlore.dev>
In-Reply-To: <553335@nixpkgs.nixlore.dev>
References: <553335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553335/commits/b3c2acebc4e14434dacd5b6dc8f1fc9278c280b9
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mrcfile/default.nix        | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/mrcfile/default.nix

diff --git a/pkgs/development/python-modules/mrcfile/default.nix b/pkgs/development/python-modules/mrcfile/default.nix
new file mode 100644
index 000000000000..7021029c2a25
--- /dev/null
+++ b/pkgs/development/python-modules/mrcfile/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  numpy,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mrcfile";
+  version = "1.5.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ccpem";
+    repo = "mrcfile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-513R/R1Sa4lZq5a1Kf3phmmuCNz6YTp3wBdOXwidfkA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "mrcfile" ];
+
+  disabledTestPaths = [
+    # NumPy 2.5 deprecation warnings become errors in these tests and cannot be overridden
+    "tests/test_bzip2mrcfile.py"
+    "tests/test_gzipmrcfile.py"
+    "tests/test_mrcfile.py"
+    "tests/test_mrcinterpreter.py"
+    "tests/test_mrcmemmap.py"
+    "tests/test_mrcobject.py"
+    "tests/test_validation.py"
+  ];
+
+  disabledTests = [
+    # Requires a large file omitted from the source distribution
+    "test_slow_async_opening"
+  ];
+
+  meta = {
+    changelog = "https://github.com/ccpem/mrcfile/releases/tag/${finalAttrs.src.tag}";
+    description = "MRC file I/O library";
+    homepage = "https://mrcfile.readthedocs.io";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rdk31 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..eae0334a54d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10894,6 +10894,8 @@ self: super: with self; {
 
   mqtt2influxdb = callPackage ../development/python-modules/mqtt2influxdb { };
 
+  mrcfile = callPackage ../development/python-modules/mrcfile { };
+
   mrjob = callPackage ../development/python-modules/mrjob { };
 
   mrsqm = callPackage ../development/python-modules/mrsqm { };
