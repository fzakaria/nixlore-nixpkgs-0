From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pydocket: init at 0.16.3
Date: Wed, 07 Jan 2026 10:05:00 +0000
Message-ID: <477688.patch.b27affadf70d@nixpkgs.nixlore.dev>
In-Reply-To: <477688@nixpkgs.nixlore.dev>
References: <477688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477688/commits/b27affadf70d163d59060eb6bd92761f033e52b6
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydocket/default.nix       | 101 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydocket/default.nix

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
new file mode 100644
index 000000000000..c0cf3d0d318d
--- /dev/null
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -0,0 +1,101 @@
+{
+  buildPythonPackage,
+  cloudpickle,
+  docker,
+  fakeredis,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  lib,
+  opentelemetry-api,
+  opentelemetry-exporter-prometheus,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-redis,
+  prometheus-client,
+  pytestCheckHook,
+  py-key-value-aio,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-timeout,
+  pytest-xdist,
+  python-json-logger,
+  redis,
+  rich,
+  typer,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "pydocket";
+  version = "0.16.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chrisguidry";
+    repo = "docket";
+    tag = version;
+    hash = "sha256-DNq+PUbh6SfazxkM7tbjEOXbh1VSJPM3jEkgn64XQ5g=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    cloudpickle
+    fakeredis
+    opentelemetry-api
+    opentelemetry-exporter-prometheus
+    opentelemetry-instrumentation
+    prometheus-client
+    py-key-value-aio
+    python-json-logger
+    redis
+    rich
+    typer
+    typing-extensions
+  ]
+  ++ fakeredis.optional-dependencies.lua
+  ++ py-key-value-aio.optional-dependencies.memory
+  ++ py-key-value-aio.optional-dependencies.redis;
+
+  pythonRelaxDeps = [
+    "fakeredis"
+    "opentelemetry-exporter-prometheus"
+    "opentelemetry-instrumentation"
+  ];
+
+  nativeCheckInputs = [
+    docker
+    opentelemetry-instrumentation-redis
+    pytest-asyncio
+    pytest-cov
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export REDIS_VERSION=memory
+  '';
+
+  disabledTests = [
+    # Require network socket binding
+    "test_healthcheck_server_returns_ok"
+    "test_exports_metrics_as_prometheus_metrics"
+    # These tests fail when using fakeredis instead of real Redis
+    "test_internal_redis_polling_spans_suppressed_by_default"
+    "test_docket_strike_xread_spans_suppressed_by_default"
+  ];
+
+  pythonImportsCheck = [ "docket" ];
+
+  meta = {
+    description = "A distributed background task system for Python";
+    homepage = "https://chrisguidry.github.io/docket/";
+    changelog = "https://github.com/chrisguidry/docket/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dc38d4e607a..78f2d4fe2660 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13265,6 +13265,8 @@ self: super: with self; {
 
   pydo = callPackage ../development/python-modules/pydo { };
 
+  pydocket = callPackage ../development/python-modules/pydocket { };
+
   pydocstyle = callPackage ../development/python-modules/pydocstyle { };
 
   pydocumentdb = callPackage ../development/python-modules/pydocumentdb { };
