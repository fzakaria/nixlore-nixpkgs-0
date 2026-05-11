From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dagster: init at 1.13.4
Date: Mon, 11 May 2026 00:45:19 +0000
Message-ID: <518895.patch.52f340a2a691@nixpkgs.nixlore.dev>
In-Reply-To: <518895@nixpkgs.nixlore.dev>
References: <518895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518895/commits/52f340a2a691f1257686e6d30a639aad68976c68
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dagster-graphql/default.nix               |  50 +++++++++
 .../python-modules/dagster-pipes/default.nix  |  37 +++++++
 .../python-modules/dagster-shared/default.nix |  50 +++++++++
 .../dagster-webserver/default.nix             |  45 ++++++++
 .../python-modules/dagster/default.nix        | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  10 ++
 6 files changed, 294 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-graphql/default.nix
 create mode 100644 pkgs/development/python-modules/dagster-pipes/default.nix
 create mode 100644 pkgs/development/python-modules/dagster-shared/default.nix
 create mode 100644 pkgs/development/python-modules/dagster-webserver/default.nix
 create mode 100644 pkgs/development/python-modules/dagster/default.nix

diff --git a/pkgs/development/python-modules/dagster-graphql/default.nix b/pkgs/development/python-modules/dagster-graphql/default.nix
new file mode 100644
index 000000000000..8fa4e54468af
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-graphql/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  dagster,
+  gql,
+  graphene,
+  requests-toolbelt,
+  starlette,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-graphql";
+  version = "1.13.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "dagster_graphql";
+    hash = "sha256-740NWSw8hmIi977f8CEv1Ri9oF+BWzSu4r+CAJ6jJ20=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    dagster
+    gql
+    graphene
+    requests-toolbelt
+    starlette
+  ];
+
+  pythonImportsCheck = [ "dagster_graphql" ];
+
+  meta = {
+    description = "GraphQL API for Dagster";
+    homepage = "https://dagster.io";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/development/python-modules/dagster-pipes/default.nix b/pkgs/development/python-modules/dagster-pipes/default.nix
new file mode 100644
index 000000000000..3aeb65884cb4
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-pipes/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-pipes";
+  version = "1.13.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "dagster_pipes";
+    hash = "sha256-qbmWXh7/XcE91nl2KK441WFD7tYXTeS33g9bVN61lvo=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "dagster_pipes" ];
+
+  meta = {
+    description = "Lightweight library for orchestration-aware execution from Dagster, runnable in any Python subprocess";
+    homepage = "https://docs.dagster.io/concepts/dagster-pipes";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lucperkins
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/dagster-shared/default.nix b/pkgs/development/python-modules/dagster-shared/default.nix
new file mode 100644
index 000000000000..5928d764e71c
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-shared/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  platformdirs,
+  pydantic,
+  pyyaml,
+  tomlkit,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-shared";
+  version = "1.13.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "dagster_shared";
+    hash = "sha256-QRastaeKrIUgJ+Q+utkURx6YME/q15kvBMO67Dn6DS0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    platformdirs
+    pydantic
+    pyyaml
+    tomlkit
+  ];
+
+  pythonImportsCheck = [ "dagster_shared" ];
+
+  meta = {
+    description = "Shared utilities and types used across the Dagster ecosystem";
+    homepage = "https://github.com/dagster-io/dagster/tree/master/python_modules/libraries/dagster-shared";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lucperkins
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/dagster-webserver/default.nix b/pkgs/development/python-modules/dagster-webserver/default.nix
new file mode 100644
index 000000000000..cbfc0a4e5d5d
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-webserver/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  dagster-graphql,
+  uvicorn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-webserver";
+  version = "1.13.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "dagster_webserver";
+    hash = "sha256-Kdpr8c6Ik9P1Ptor4O3+jrDm7FzEQTny33jwyz6CUzE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    dagster-graphql
+    uvicorn
+  ];
+
+  pythonImportsCheck = [ "dagster_webserver" ];
+
+  meta = {
+    description = "Web UI and server for Dagster";
+    homepage = "https://dagster.io";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "dagster-webserver";
+    maintainers = with lib.maintainers; [ lucperkins ];
+  };
+})
diff --git a/pkgs/development/python-modules/dagster/default.nix b/pkgs/development/python-modules/dagster/default.nix
new file mode 100644
index 000000000000..9a654dc7e1ec
--- /dev/null
+++ b/pkgs/development/python-modules/dagster/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  alembic,
+  antlr4-python3-runtime,
+  click,
+  coloredlogs,
+  dagster-pipes,
+  dagster-shared,
+  docstring-parser,
+  filelock,
+  grpcio,
+  grpcio-health-checking,
+  jinja2,
+  protobuf,
+  psutil,
+  python-dateutil,
+  python-dotenv,
+  pytz,
+  requests,
+  rich,
+  structlog,
+  tabulate,
+  tomli,
+  toposort,
+  tqdm,
+  tzdata,
+  universal-pathlib,
+  watchdog,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster";
+  version = "1.13.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-chQjTEzyV6J24BtmLncLxpq1uu/ydVSHsvSU2fHAtTI=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [
+    "coloredlogs" # coloredlogs<=14.0,>=6.1 not satisfied by version 15.0.1
+    "protobuf" # protobuf<7,>=4 not satisfied by version 7.34.1
+  ];
+
+  dependencies = [
+    alembic
+    antlr4-python3-runtime
+    click
+    coloredlogs
+    dagster-pipes
+    dagster-shared
+    docstring-parser
+    filelock
+    grpcio
+    grpcio-health-checking
+    jinja2
+    protobuf
+    psutil
+    python-dateutil
+    python-dotenv
+    pytz
+    requests
+    rich
+    structlog
+    tabulate
+    tomli
+    toposort
+    tqdm
+    tzdata
+    universal-pathlib
+    watchdog
+  ];
+
+  # Dagster's test suite requires a number of things that don't fit with Nix's sandboxing
+  # model, including a running Postgres instance and gRPC servers.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster" ];
+
+  meta = {
+    description = "Orchestration platform for the development, production, and observation of data assets";
+    homepage = "https://dagster.io";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lucperkins
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89dc567da3b0..d1033d51b3a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3555,6 +3555,16 @@ self: super: with self; {
 
   daff = callPackage ../development/python-modules/daff { };
 
+  dagster = callPackage ../development/python-modules/dagster { };
+
+  dagster-graphql = callPackage ../development/python-modules/dagster-graphql { };
+
+  dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
+
+  dagster-shared = callPackage ../development/python-modules/dagster-shared { };
+
+  dagster-webserver = callPackage ../development/python-modules/dagster-webserver { };
+
   dahlia = callPackage ../development/python-modules/dahlia { };
 
   daiquiri = callPackage ../development/python-modules/daiquiri { };
