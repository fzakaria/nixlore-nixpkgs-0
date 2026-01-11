From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python313Packages.flowsint-core: init at 1.0.0
Date: Sun, 11 Jan 2026 21:54:56 +0000
Message-ID: <479162.patch.4f322a334c3b@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/4f322a334c3bee98c5d0b83ec21b30c3e5daf17b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core utilities and base classes for flowsint modules

https://github.com/reconurge/flowsint/blob/main/flowsint-core
---
 .../python-modules/flowsint-core/default.nix  | 112 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/flowsint-core/default.nix

diff --git a/pkgs/development/python-modules/flowsint-core/default.nix b/pkgs/development/python-modules/flowsint-core/default.nix
new file mode 100644
index 000000000000..f86fa2e9546f
--- /dev/null
+++ b/pkgs/development/python-modules/flowsint-core/default.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  alembic,
+  asyncpg,
+  bcrypt,
+  buildPythonPackage,
+  celery,
+  cryptography,
+  docker,
+  fastapi,
+  fetchFromGitHub,
+  #flowsint-enrichers,
+  flowsint,
+  flowsint-types,
+  neo4j,
+  networkx,
+  openpyxl,
+  passlib,
+  phonenumbers,
+  poetry-core,
+  psycopg2,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dotenv,
+  python-jose,
+  python-multipart,
+  redis,
+  requests,
+  sqlalchemy,
+  sse-starlette,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flowsint-core";
+  pyproject = true;
+
+  inherit (flowsint) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  pythonRelaxDeps = [
+    "alembic"
+    "bcrypt"
+    "cryptography"
+    "neo4j"
+    "networkx"
+    "redis"
+    "sse-starlette"
+  ];
+
+  pythonRemoveDeps = [
+    # Circular dependency
+    "flowsint-enrichers"
+    "psycopg2-binary"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    alembic
+    asyncpg
+    bcrypt
+    celery
+    cryptography
+    docker
+    flowsint-types
+    neo4j
+    networkx
+    openpyxl
+    passlib
+    phonenumbers
+    psycopg2
+    pydantic
+    python-dotenv
+    python-jose
+    python-multipart
+    redis
+    requests
+    sqlalchemy
+    sse-starlette
+  ]
+  ++ passlib.optional-dependencies.bcrypt
+  ++ pydantic.optional-dependencies.email
+  ++ python-jose.optional-dependencies.cryptography;
+
+  nativeCheckInputs = [
+    fastapi
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  env.AUTH_SECRET = "Test";
+  env.REDIS_URL = "redis://localhost";
+
+  pythonImportsCheck = [ "flowsint_core" ];
+
+  disabledTestPaths = [
+    # Test requires Neo4j
+    "tests/enrichers/test_enricher_base_simplified_api.py"
+    "tests/test_enricher_base_simplified_api.py"
+    "tests/vault/test_enricher_vault_integration.py"
+  ];
+
+  meta = {
+    description = "Core utilities and base classes for flowsint modules";
+    homepage = "https://github.com/reconurge/flowsint/blob/main/flowsint-core";
+    changelog = "https://github.com/reconurge/flowsint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1008f4c3fe83..d5fdb7095b1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5902,6 +5902,8 @@ self: super: with self; {
 
   flowmc = callPackage ../development/python-modules/flowmc { };
 
+  flowsint-core = callPackage ../development/python-modules/flowsint-core { };
+
   flowsint-types = callPackage ../development/python-modules/flowsint-types { };
 
   fluent-logger = callPackage ../development/python-modules/fluent-logger { };
