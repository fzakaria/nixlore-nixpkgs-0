From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorq: init at 0.3.23
Date: Mon, 11 May 2026 04:30:31 +0000
Message-ID: <518927.patch.865372bc4018@nixpkgs.nixlore.dev>
In-Reply-To: <518927@nixpkgs.nixlore.dev>
References: <518927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518927/commits/865372bc40182f14fbcc126777e6c44730b2f404
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cityhash/default.nix       |  39 ++++
 .../python-modules/envyaml/default.nix        |  37 ++++
 .../python-modules/py-yaml12/default.nix      |  42 ++++
 .../python-modules/xorq/default.nix           | 185 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   8 +
 5 files changed, 311 insertions(+)
 create mode 100644 pkgs/development/python-modules/cityhash/default.nix
 create mode 100644 pkgs/development/python-modules/envyaml/default.nix
 create mode 100644 pkgs/development/python-modules/py-yaml12/default.nix
 create mode 100644 pkgs/development/python-modules/xorq/default.nix

diff --git a/pkgs/development/python-modules/cityhash/default.nix b/pkgs/development/python-modules/cityhash/default.nix
new file mode 100644
index 000000000000..6c064d0448de
--- /dev/null
+++ b/pkgs/development/python-modules/cityhash/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # dependencies
+  py-cpuinfo,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cityhash";
+  version = "0.4.10";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-fjXamq9fz5HaP+ojQFh021X/pYsavEQdOczgyHBKnBU=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [ py-cpuinfo ];
+
+  pythonImportsCheck = [ "cityhash" ];
+
+  meta = {
+    description = "Python bindings for FarmHash and CityHash, a fast non-cryptographic hash algorithm";
+    homepage = "https://github.com/escherba/python-cityhash";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/development/python-modules/envyaml/default.nix b/pkgs/development/python-modules/envyaml/default.nix
new file mode 100644
index 000000000000..079a338e8163
--- /dev/null
+++ b/pkgs/development/python-modules/envyaml/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "envyaml";
+  version = "1.10.211231";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-iPigdhWePDF9NFCl9AQTK2rJGuzuSTTqcurGX5EfEkQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ pyyaml ];
+
+  pythonImportsCheck = [ "envyaml" ];
+
+  meta = {
+    description = "Simple YAML configuration file parser ";
+    homepage = "https://github.com/thesimj/${finalAttrs.pname}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/development/python-modules/py-yaml12/default.nix b/pkgs/development/python-modules/py-yaml12/default.nix
new file mode 100644
index 000000000000..3bf6f8693d37
--- /dev/null
+++ b/pkgs/development/python-modules/py-yaml12/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  cargo,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-yaml12";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "py_yaml12";
+    hash = "sha256-57YUD61W1VKObVHHuP95vbJ2Mbc6mnwbxLVf2hvduu8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-/t8PXO5E9Avr7yQ8Ba/VvbQ/+2/6Vd+AeZRcqqTpOOw=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  meta = {
+    description = "YAML 1.2 parser/formatter for Python, implemented in Rust for speed and correctness";
+    homepage = "https://posit-dev.github.io/py-yaml12";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/development/python-modules/xorq/default.nix b/pkgs/development/python-modules/xorq/default.nix
new file mode 100644
index 000000000000..60a912bc849e
--- /dev/null
+++ b/pkgs/development/python-modules/xorq/default.nix
@@ -0,0 +1,185 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  cargo,
+  rustc,
+  rustPlatform,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  atpublic,
+  attrs,
+  cityhash,
+  cloudpickle,
+  cryptography,
+  dask,
+  datafusion,
+  duckdb,
+  envyaml,
+  filelock,
+  geoarrow-types,
+  git-annex,
+  gitpython,
+  ibis-framework,
+  opentelemetry-exporter-otlp,
+  opentelemetry-exporter-otlp-proto-grpc,
+  opentelemetry-exporter-prometheus,
+  pandas,
+  parsy,
+  psycopg2,
+  py-yaml12,
+  pyarrow,
+  pyiceberg,
+  pythran,
+  pytz,
+  rich,
+  snowflake-connector-python,
+  sqlglot,
+  structlog,
+  textual,
+  tomlkit,
+  uv,
+}:
+
+let
+  # this package is intended only for internal use by xorq:
+  # https://github.com/xorq-labs/xorq-datafusion
+  xorq-datafusion = buildPythonPackage (finalAttrs: {
+    pname = "xorq-datafusion";
+    version = "0.2.5";
+    pyproject = true;
+
+    disabled = pythonOlder "3.10";
+
+    src = fetchPypi {
+      inherit (finalAttrs) version;
+      pname = "xorq_datafusion";
+      hash = "sha256-PoHmnFhVZJStNyj44n+9v3ecpn/OM5gMhOl9u2aIPnA=";
+    };
+
+    postPatch = ''
+      rm -f rust-toolchain.toml
+    '';
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) src;
+      hash = "sha256-FMP+29LUFsB92cIyl1YJSrKSRymgKZtCJOiU/8SK/o0=";
+    };
+
+    nativeBuildInputs = [
+      cargo
+      rustc
+      rustPlatform.cargoSetupHook
+      rustPlatform.maturinBuildHook
+    ];
+
+    dependencies = [
+      pyarrow
+    ];
+
+    pythonRelaxDeps = [
+      "pyarrow"
+    ];
+
+    pythonImportsCheck = [ "xorq_datafusion" ];
+  });
+in
+buildPythonPackage (finalAttrs: {
+  pname = "xorq";
+  version = "0.3.23";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-c64yiZQ74cOErI7iNA0YnECXqCYoKnO0SgzvzvtOj18=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    atpublic
+    attrs
+    cityhash
+    cloudpickle
+    cryptography
+    dask
+    envyaml
+    filelock
+    geoarrow-types
+    git-annex
+    gitpython
+    opentelemetry-exporter-otlp
+    opentelemetry-exporter-otlp-proto-grpc
+    opentelemetry-exporter-prometheus
+    pandas
+    parsy
+    py-yaml12
+    pyarrow
+    pythran
+    pytz
+    rich
+    snowflake-connector-python
+    sqlglot
+    structlog
+    textual
+    tomlkit
+    uv
+    xorq-datafusion
+  ];
+
+  pythonRelaxDeps = [
+    "atpublic"
+    "dask"
+    "opentelemetry-exporter-prometheus"
+    "pyarrow"
+    "sqlglot"
+  ];
+
+  pythonRemoveDeps = [ "git-annex" ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ git-annex ])
+  ];
+
+  optional-dependencies = {
+    datafusion = [ datafusion ];
+    duckdb = [ duckdb ];
+    ibis = [ ibis-framework ];
+    pyiceberg = [
+      pyiceberg
+    ]
+    ++ pyiceberg.optional-dependencies.sql-sqlite
+    ++ pyiceberg.optional-dependencies.sql-postgres;
+    snowflake = [ snowflake-connector-python ];
+
+    # Not yet available:
+    # bsl = [ boring-semantic-layer ];
+    # databricks = [ adbc-driver-manager databricks-sql-connector ];
+    # gizmosql = [ adbc-driver-gizmosql duckdb ];
+    # postgres = [ adbc-driver-postgresql psycopg ];
+    # sqlite = [ adbc-driver-sqlite ];
+    # trino = [ trino ];
+  };
+
+  pythonImportsCheck = [ "xorq" ];
+
+  meta = {
+    description = "Compute manifest and composable tools for ML, built on Ibis, DataFusion, and Arrow Flight";
+    homepage = "https://xorq.dev";
+    changelog = "https://github.com/xorq-labs/xorq/blob/main/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "xorq";
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c08a84cbf5c..940cdc1298ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2789,6 +2789,8 @@ self: super: with self; {
 
   citeproc-py = callPackage ../development/python-modules/citeproc-py { };
 
+  cityhash = callPackage ../development/python-modules/cityhash { };
+
   cjkwrap = callPackage ../development/python-modules/cjkwrap { };
 
   ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
@@ -5144,6 +5146,8 @@ self: super: with self; {
 
   envs = callPackage ../development/python-modules/envs { };
 
+  envyaml = callPackage ../development/python-modules/envyaml { };
+
   enzyme = callPackage ../development/python-modules/enzyme { };
 
   epaper-dithering = callPackage ../development/python-modules/epaper-dithering { };
@@ -13549,6 +13553,8 @@ self: super: with self; {
 
   py-vapid = callPackage ../development/python-modules/py-vapid { };
 
+  py-yaml12 = callPackage ../development/python-modules/py-yaml12 { };
+
   py-zabbix = callPackage ../development/python-modules/py-zabbix { };
 
   py2bit = callPackage ../development/python-modules/py2bit { };
@@ -21879,6 +21885,8 @@ self: super: with self; {
 
   xonsh = callPackage ../by-name/xo/xonsh/unwrapped.nix { };
 
+  xorq = callPackage ../development/python-modules/xorq { };
+
   xpath-expressions = callPackage ../development/python-modules/xpath-expressions { };
 
   xpybutil = callPackage ../development/python-modules/xpybutil { };
