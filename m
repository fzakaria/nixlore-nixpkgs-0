From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] prefect: use toPythonApplication
Date: Tue, 28 Apr 2026 03:59:10 +0000
Message-ID: <514306.patch.71081b578dc7@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/71081b578dc79915ba20750d52108e754f2d9091
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prefect/package.nix           | 208 +-------------
 .../python-modules/prefect/default.nix        | 268 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 270 insertions(+), 208 deletions(-)
 create mode 100644 pkgs/development/python-modules/prefect/default.nix

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index c23de54e11c9..3665acfe6825 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -1,207 +1 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  nixosTests,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "prefect";
-  version = "3.5.0";
-  pyproject = true;
-
-  # Trying to install from source is challenging
-  # the packaging is using versioningit and looking for
-  # .git directory
-  # Source will be missing sdist, uv.lock, ui artefacts ...
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BazzO+gR/mLcx+tlysPMJzcqmctUU0LSYL0YMZMyVrg=";
-  };
-
-  pythonRelaxDeps = [
-    "websockets"
-    "typer"
-  ];
-
-  build-system = with python3Packages; [
-    hatchling
-    versioningit
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      aiosqlite
-      alembic
-      apprise
-      asyncpg
-      click
-      cryptography
-      dateparser
-      docker
-      graphviz
-      jinja2
-      jinja2-humanize-extension
-      humanize
-      pytz
-      readchar
-      sqlalchemy
-      typer
-      # client dependencies
-      anyio
-      asgi-lifespan
-      cachetools
-      cloudpickle
-      coolname
-      exceptiongroup
-      fastapi
-      fsspec
-      # graphviz already included
-      griffe
-      httpcore
-      httpx
-      jsonpatch
-      jsonschema
-      opentelemetry-api
-      orjson
-      packaging
-      pathspec
-      pendulum
-      pluggy
-      prometheus-client
-      pydantic
-      pydantic-core
-      pydantic-extra-types
-      pydantic-settings
-      python-dateutil
-      python-slugify
-      python-socks
-      pyyaml
-      rfc3339-validator
-      rich
-      ruamel-yaml
-      semver
-      sniffio
-      toml
-      typing-extensions
-      ujson
-      uvicorn
-      websockets
-      whenever
-      uv
-      semver
-    ]
-    ++ sqlalchemy.optional-dependencies.asyncio
-    ++ httpx.optional-dependencies.http2;
-
-  optional-dependencies = with python3Packages; {
-    aws = [
-      # prefect-aws
-    ];
-    azure = [
-      # prefect-azure
-    ];
-    bitbucket = [
-      # prefect-bitbucket
-    ];
-    dask = [
-      # prefect-dask
-    ];
-    databricks = [
-      # prefect-databricks
-    ];
-    dbt = [
-      # prefect-dbt
-    ];
-    docker = [
-      # prefect-docker
-    ];
-    email = [
-      # prefect-email
-    ];
-    gcp = [
-      # prefect-gcp
-    ];
-    github = [
-      # prefect-github
-    ];
-    gitlab = [
-      # prefect-gitlab
-    ];
-    kubernetes = [
-      # prefect-kubernetes
-    ];
-    otel = [
-      opentelemetry-distro
-      opentelemetry-exporter-otlp
-      opentelemetry-instrumentation
-      opentelemetry-instrumentation-logging
-      opentelemetry-test-utils
-    ];
-    ray = [
-      # prefect-ray
-    ];
-    redis = [
-      # prefect-redis
-    ];
-    shell = [
-      # prefect-shell
-    ];
-    slack = [
-      # prefect-slack
-    ];
-    snowflake = [
-      # prefect-snowflake
-    ];
-    sqlalchemy = [
-      # prefect-sqlalchemy
-    ];
-  };
-
-  makeWrapperArgs = [
-    # Add the installed directories to the python path so the worker can find them
-    "--prefix PYTHONPATH : ${python3Packages.makePythonPath dependencies}"
-    "--prefix PYTHONPATH : $out/${python3Packages.python.sitePackages}"
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) prefect;
-
-    updateScript = nix-update-script {
-      extraArgs = [
-        # avoid pre‐releases
-        "--version-regex"
-        "^(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    };
-  };
-
-  # Tests are not included in the pypi source
-  doCheck = false;
-  # nativeCheckInputs = (
-  #   with python3Packages;
-  #   [
-  #     pytestCheckHook
-  #     pytest-asyncio
-  #     pytest-cov
-  #     pytest-env
-  #     # pytest-flakefinder
-  #     pytest-mypy-plugins
-  #     pytest-timeout
-  #     pytest-xdist
-  #   ]
-  # );
-
-  meta = {
-    description = "Workflow orchestration framework for building resilient data pipelines in Python";
-    homepage = "https://github.com/PrefectHQ/prefect";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      happysalada
-      mrmebelman
-    ];
-    mainProgram = "prefect";
-  };
-}
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.prefect
diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
new file mode 100644
index 000000000000..9514992b7988
--- /dev/null
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -0,0 +1,268 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  makePythonPath,
+  nixosTests,
+  nix-update-script,
+  python,
+
+  aiosqlite,
+  alembic,
+  anyio,
+  apprise,
+  asgi-lifespan,
+  asyncpg,
+  cachetools,
+  click,
+  cloudpickle,
+  coolname,
+  cryptography,
+  dateparser,
+  docker,
+  exceptiongroup,
+  fastapi,
+  fsspec,
+  graphviz,
+  griffe,
+  hatchling,
+  httpcore,
+  httpx,
+  humanize,
+  jinja2-humanize-extension,
+  jinja2,
+  jsonpatch,
+  jsonschema,
+  opentelemetry-api,
+  opentelemetry-distro,
+  opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-logging,
+  opentelemetry-test-utils,
+  orjson,
+  packaging,
+  pathspec,
+  pendulum,
+  pluggy,
+  prometheus-client,
+  pydantic-core,
+  pydantic-extra-types,
+  pydantic-settings,
+  pydantic,
+  python-dateutil,
+  python-slugify,
+  python-socks,
+  pytz,
+  pyyaml,
+  readchar,
+  rfc3339-validator,
+  rich,
+  ruamel-yaml,
+  semver,
+  sniffio,
+  sqlalchemy,
+  toml,
+  typer,
+  typing-extensions,
+  ujson,
+  uv,
+  uvicorn,
+  versioningit,
+  websockets,
+  whenever,
+}:
+
+buildPythonPackage rec {
+  pname = "prefect";
+  version = "3.5.0";
+  pyproject = true;
+
+  # Trying to install from source is challenging
+  # the packaging is using versioningit and looking for
+  # .git directory
+  # Source will be missing sdist, uv.lock, ui artefacts ...
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BazzO+gR/mLcx+tlysPMJzcqmctUU0LSYL0YMZMyVrg=";
+  };
+
+  pythonRelaxDeps = [
+    "websockets"
+    "typer"
+  ];
+
+  build-system = [
+    hatchling
+    versioningit
+  ];
+
+  dependencies = [
+    aiosqlite
+    alembic
+    apprise
+    asyncpg
+    click
+    cryptography
+    dateparser
+    docker
+    graphviz
+    jinja2
+    jinja2-humanize-extension
+    humanize
+    pytz
+    readchar
+    sqlalchemy
+    typer
+    # client dependencies
+    anyio
+    asgi-lifespan
+    cachetools
+    cloudpickle
+    coolname
+    exceptiongroup
+    fastapi
+    fsspec
+    # graphviz already included
+    griffe
+    httpcore
+    httpx
+    jsonpatch
+    jsonschema
+    opentelemetry-api
+    orjson
+    packaging
+    pathspec
+    pendulum
+    pluggy
+    prometheus-client
+    pydantic
+    pydantic-core
+    pydantic-extra-types
+    pydantic-settings
+    python-dateutil
+    python-slugify
+    python-socks
+    pyyaml
+    rfc3339-validator
+    rich
+    ruamel-yaml
+    semver
+    sniffio
+    toml
+    typing-extensions
+    ujson
+    uvicorn
+    websockets
+    whenever
+    uv
+    semver
+  ]
+  ++ sqlalchemy.optional-dependencies.asyncio
+  ++ httpx.optional-dependencies.http2;
+
+  optional-dependencies = {
+    aws = [
+      # prefect-aws
+    ];
+    azure = [
+      # prefect-azure
+    ];
+    bitbucket = [
+      # prefect-bitbucket
+    ];
+    dask = [
+      # prefect-dask
+    ];
+    databricks = [
+      # prefect-databricks
+    ];
+    dbt = [
+      # prefect-dbt
+    ];
+    docker = [
+      # prefect-docker
+    ];
+    email = [
+      # prefect-email
+    ];
+    gcp = [
+      # prefect-gcp
+    ];
+    github = [
+      # prefect-github
+    ];
+    gitlab = [
+      # prefect-gitlab
+    ];
+    kubernetes = [
+      # prefect-kubernetes
+    ];
+    otel = [
+      opentelemetry-distro
+      opentelemetry-exporter-otlp
+      opentelemetry-instrumentation
+      opentelemetry-instrumentation-logging
+      opentelemetry-test-utils
+    ];
+    ray = [
+      # prefect-ray
+    ];
+    redis = [
+      # prefect-redis
+    ];
+    shell = [
+      # prefect-shell
+    ];
+    slack = [
+      # prefect-slack
+    ];
+    snowflake = [
+      # prefect-snowflake
+    ];
+    sqlalchemy = [
+      # prefect-sqlalchemy
+    ];
+  };
+
+  makeWrapperArgs = [
+    # Add the installed directories to the python path so the worker can find them
+    "--prefix PYTHONPATH : ${makePythonPath dependencies}"
+    "--prefix PYTHONPATH : $out/${python.sitePackages}"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) prefect;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        # avoid pre‐releases
+        "--version-regex"
+        "^(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  # Tests are not included in the pypi source
+  doCheck = false;
+  # nativeCheckInputs = [
+  #   pytestCheckHook
+  #   pytest-asyncio
+  #   pytest-cov
+  #   pytest-env
+  #   # pytest-flakefinder
+  #   pytest-mypy-plugins
+  #   pytest-timeout
+  #   pytest-xdist
+  # ];
+
+  meta = {
+    description = "Workflow orchestration framework for building resilient data pipelines in Python";
+    homepage = "https://github.com/PrefectHQ/prefect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      happysalada
+      mrmebelman
+    ];
+    mainProgram = "prefect";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f5a793f86e2..fa10652eb08e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12905,7 +12905,7 @@ self: super: with self; {
 
   precisely = callPackage ../development/python-modules/precisely { };
 
-  prefect = toPythonModule pkgs.prefect;
+  prefect = callPackage ../development/python-modules/prefect { };
 
   prefixed = callPackage ../development/python-modules/prefixed { };
 
