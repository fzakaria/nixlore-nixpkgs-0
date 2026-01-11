From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.flowsint-api: init at 1.0.0
Date: Sun, 11 Jan 2026 21:55:00 +0000
Message-ID: <479162.patch.28ae39c403f0@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/28ae39c403f00623295cfd3b699f0a507dc038be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API server for flowsint

https://github.com/reconurge/flowsint/blob/main/flowsint-api
---
 .../python-modules/flowsint-api/default.nix   | 103 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/flowsint-api/default.nix

diff --git a/pkgs/development/python-modules/flowsint-api/default.nix b/pkgs/development/python-modules/flowsint-api/default.nix
new file mode 100644
index 000000000000..ca033f3c4668
--- /dev/null
+++ b/pkgs/development/python-modules/flowsint-api/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  alembic,
+  asyncpg,
+  bcrypt,
+  celery,
+  email-validator,
+  fastapi,
+  flowsint,
+  flowsint-core,
+  flowsint-types,
+  jsonschema,
+  mistralai,
+  neo4j,
+  networkx,
+  openpyxl,
+  passlib,
+  psycopg2,
+  pydantic,
+  python-dotenv,
+  python-jose,
+  python-multipart,
+  redis,
+  requests,
+  sqlalchemy,
+  sse-starlette,
+  uvicorn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flowsint-api";
+  pyproject = true;
+
+  inherit (flowsint) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  pythonRelaxDeps = [
+    "alembic"
+    "asyncpg"
+    "bcrypt"
+    "cryptography"
+    "fastapi"
+    "jsonschema"
+    "mistralai"
+    "neo4j"
+    "networkx"
+    "python-multipart"
+    "redis"
+    "sse-starlette"
+    "uvicorn"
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
+    bcrypt
+    celery
+    email-validator
+    fastapi
+    flowsint-core
+    flowsint-types
+    jsonschema
+    mistralai
+    neo4j
+    networkx
+    openpyxl
+    passlib
+    psycopg2
+    pydantic
+    python-dotenv
+    python-jose
+    redis
+    requests
+    sqlalchemy
+    sse-starlette
+    uvicorn
+  ]
+  ++ passlib.optional-dependencies.bcrypt
+  ++ python-jose.optional-dependencies.cryptography;
+
+  # Circular dependency
+  doCheck = false;
+  #pythonImportsCheck = [ "flowsint.api" ];
+
+  meta = {
+    description = "API server for flowsint";
+    homepage = "https://github.com/reconurge/flowsint/blob/main/flowsint-api";
+    changelog = "https://github.com/reconurge/flowsint/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ddcab49afcc..60579645578e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5902,6 +5902,8 @@ self: super: with self; {
 
   flowmc = callPackage ../development/python-modules/flowmc { };
 
+  flowsint-api = callPackage ../development/python-modules/flowsint-api { };
+
   flowsint-core = callPackage ../development/python-modules/flowsint-core { };
 
   flowsint-enrichers = callPackage ../development/python-modules/flowsint-enrichers { };
