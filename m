From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.contextily: init at 1.7.0
Date: Thu, 18 Jun 2026 21:24:28 +0000
Message-ID: <533107.patch.7037ba0cdab3@nixpkgs.nixlore.dev>
In-Reply-To: <533107@nixpkgs.nixlore.dev>
References: <533107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533107/commits/7037ba0cdab36e8a7d79131b888c83d4b19a2de0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/contextily/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/contextily/default.nix

diff --git a/pkgs/development/python-modules/contextily/default.nix b/pkgs/development/python-modules/contextily/default.nix
new file mode 100644
index 000000000000..366daf7e8260
--- /dev/null
+++ b/pkgs/development/python-modules/contextily/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  geopy,
+  joblib,
+  matplotlib,
+  mercantile,
+  numpy,
+  pillow,
+  rasterio,
+  requests,
+  xyzservices,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "contextily";
+  version = "1.7.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ZTT6pXAribRtDYG0xTh1Ty2LPdjMKYRUsRzO36Z+c6w=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    geopy
+    joblib
+    matplotlib
+    mercantile
+    numpy
+    pillow
+    rasterio
+    requests
+    xyzservices
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestMarks = [
+    "network"
+  ];
+
+  disabledTests = [
+    # Tries to geocode through Nominatim.
+    "test_place_with_custom_headers"
+  ];
+
+  pythonImportsCheck = [ "contextily" ];
+
+  meta = {
+    description = "Context geo-tiles in Python";
+    homepage = "https://github.com/geopandas/contextily";
+    changelog = "https://github.com/geopandas/contextily/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ siraben ];
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b46df1489f11..09e9fa5986a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3232,6 +3232,8 @@ self: super: with self; {
 
   contexter = callPackage ../development/python-modules/contexter { };
 
+  contextily = callPackage ../development/python-modules/contextily { };
+
   contextlib2 = callPackage ../development/python-modules/contextlib2 { };
 
   contexttimer = callPackage ../development/python-modules/contexttimer { };
