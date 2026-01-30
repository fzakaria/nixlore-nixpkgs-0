From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.a2a-sdk: init at 0.3.22
Date: Fri, 30 Jan 2026 20:08:20 +0000
Message-ID: <485455.patch.b8d3abf570ad@nixpkgs.nixlore.dev>
In-Reply-To: <485455@nixpkgs.nixlore.dev>
References: <485455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485455/commits/b8d3abf570adbb1d3532166a9d5e8daefa56ad46
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python SDK for the Agent2Agent (A2A) Protocol

https://github.com/a2aproject/a2a-python
---
 .../python-modules/a2a-sdk/default.nix        | 101 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/a2a-sdk/default.nix

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
new file mode 100644
index 000000000000..d352cc2f5bfd
--- /dev/null
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  aiosqlite,
+  buildPythonPackage,
+  cryptography,
+  fastapi,
+  fetchFromGitHub,
+  google-api-core,
+  grpcio-reflection,
+  grpcio-tools,
+  grpcio,
+  hatchling,
+  httpx-sse,
+  httpx,
+  opentelemetry-api,
+  opentelemetry-sdk,
+  protobuf,
+  pydantic,
+  pyjwt,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonAtLeast,
+  respx,
+  sqlalchemy,
+  sse-starlette,
+  starlette,
+  uv-dynamic-versioning,
+  uvicorn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "a2a-sdk";
+  version = "0.3.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "a2aproject";
+    repo = "a2a-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RGD55BGxWSPJXKqDPcTYW3pIzlOVPoOqd3hyTArifqc=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    google-api-core
+    httpx
+    httpx-sse
+    protobuf
+    pydantic
+  ];
+
+  optional-dependencies = {
+    encryption = [ cryptography ];
+    grpc = [
+      grpcio
+      grpcio-reflection
+      grpcio-tools
+    ];
+    http-server = [
+      fastapi
+      sse-starlette
+      starlette
+    ];
+    mysql = [ sqlalchemy ];
+    postgresql = [ sqlalchemy ];
+    signing = [ pyjwt ];
+    sqlite = [ sqlalchemy ];
+    telemetry = [
+      opentelemetry-api
+      opentelemetry-sdk
+    ];
+  };
+
+  nativeCheckInputs = [
+    aiosqlite
+    pytest-asyncio
+    pytestCheckHook
+    respx
+    uvicorn
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "a2a" ];
+
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # _pickle.PicklingError: Can't pickle local object <function...
+    "test_notification_triggering"
+  ];
+
+  meta = {
+    description = "Python SDK for the Agent2Agent (A2A) Protocol";
+    homepage = "https://github.com/a2aproject/a2a-python";
+    changelog = "https://github.com/a2aproject/a2a-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abd85a81e1d8..8265b687275b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29,6 +29,8 @@ self: super: with self; {
 
   # by_regex ensures inherit statements are sorted after the (first) attribute name that is inherited.
   # keep-sorted start block=yes newline_separated=yes by_regex=["(?:inherit\\s+\\([^)]+\\)\\n?\\s*)?(.+)"]
+  a2a-sdk = callPackage ../development/python-modules/a2a-sdk { };
+
   a2wsgi = callPackage ../development/python-modules/a2wsgi { };
 
   aafigure = callPackage ../development/python-modules/aafigure { };
