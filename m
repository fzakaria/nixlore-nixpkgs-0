From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.quackosm: init at 0.8.2
Date: Sun, 21 Jul 2024 04:47:10 +0000
Message-ID: <328819.patch.5a48041b0b41@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/5a48041b0b4136eed76e241bb8502779e2bf1a3a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove srai

quackosm
---
 .../python-modules/quackosm/default.nix       | 112 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/quackosm/default.nix

diff --git a/pkgs/development/python-modules/quackosm/default.nix b/pkgs/development/python-modules/quackosm/default.nix
new file mode 100644
index 000000000000..af9b23d17f8a
--- /dev/null
+++ b/pkgs/development/python-modules/quackosm/default.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pdm-backend,
+  poetry-core,
+
+  beautifulsoup4,
+  duckdb,
+  geoarrow-pandas,
+  geoarrow-pyarrow,
+  geoarrow-rust-core,
+  geopandas,
+  h3,
+  osmnx,
+  polars,
+  pooch,
+  psutil,
+  pyarrow-ops,
+  pyarrow,
+  geohash,
+  requests,
+  rich,
+  shapely,
+  tqdm,
+  typeguard,
+
+  pytest-parametrization,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "quackosm";
+  version = "0.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kraina-ai";
+    repo = "quackosm";
+    tag = version;
+    hash = "sha256-Xm3VHK4dJQLTWmSadz/XnFHngLRJhANzYNPjs/pidZI=";
+  };
+
+  build-system = [
+    poetry-core
+    pdm-backend
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    duckdb
+    geoarrow-pandas
+    geoarrow-pyarrow
+    geoarrow-rust-core
+    geopandas
+    h3
+    osmnx
+    polars
+    pooch
+    psutil
+    pyarrow-ops
+    pyarrow
+    geohash
+    requests
+    rich
+    shapely
+    tqdm
+    typeguard
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-parametrization
+    pytest-mock
+  ];
+
+  disabledTests = [
+    # test requires internet
+    "test_parquet_exception_wrapping"
+    "test_uncovered_geometry_extract"
+  ];
+
+  preCheck =
+    let
+      disabled-test-paths = [
+        # tests requires srai
+        "tests/base/test_cli.py"
+        "tests/base/test_intersection.py"
+        "tests/base/test_osm_tags_filtering.py"
+        "tests/base/test_pbf_file_reader.py"
+        "tests/benchmark/test_big_file.py"
+
+        # requires internet
+        "tests/base/test_osm_extracts.py"
+      ];
+    in
+    ''
+      rm ${lib.concatStringsSep " " disabled-test-paths}
+
+      export HOME=$(mktemp -d)
+    '';
+
+  pythonImportsCheck = [ "quackosm" ];
+
+  meta = {
+    description = "CLI tool for reading OpenStreetMap PBF files using DuckDB";
+    homepage = "https://github.com/kraina-ai/quackosm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37bd56acb803..653230f90e8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14117,6 +14117,8 @@ self: super: with self; {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  quackosm = callPackage ../development/python-modules/quackosm { };
+
   quadprog = callPackage ../development/python-modules/quadprog { };
 
   qualysclient = callPackage ../development/python-modules/qualysclient { };
