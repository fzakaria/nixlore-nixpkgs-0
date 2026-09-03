From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pytest-tripwire: init at 0.21.1
Date: Thu, 03 Sep 2026 06:45:06 +0000
Message-ID: <559403.patch.ca03b1895750@nixpkgs.nixlore.dev>
In-Reply-To: <559403@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403/commits/ca03b18957506a76d3afc6a9a07d81c825efbc8c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-tripwire/default.nix               | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-tripwire/default.nix

diff --git a/pkgs/development/python-modules/pytest-tripwire/default.nix b/pkgs/development/python-modules/pytest-tripwire/default.nix
new file mode 100644
index 000000000000..e72a02381bbd
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-tripwire/default.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  hatchling,
+
+  tomli,
+  exceptiongroup,
+
+  httpx,
+  requests,
+  dirty-equals,
+  websockets,
+  websocket-client,
+  redis,
+  aiohttp,
+  psycopg2-binary,
+  asyncpg,
+  boto3,
+  pika,
+  celery,
+  pymemcache,
+  pymongo,
+  pyjwt,
+  cryptography,
+  elasticsearch,
+  paramiko,
+  mcp,
+
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-grpc,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-tripwire";
+  version = "0.21.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "axiomantic";
+    repo = "pytest-tripwire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AJqenh2m1h54Xk1C88a81f7qTg3yr86Korpquy4sF1g=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    tomli
+    exceptiongroup
+  ];
+  optional-dependencies = {
+    http = [
+      httpx
+      requests
+    ];
+
+    matchers = [ dirty-equals ];
+
+    websockets = [
+      websockets
+      websocket-client
+    ];
+
+    redis = [ redis ];
+    aiohttp = [ aiohttp ];
+    psycopg2 = [ psycopg2-binary ];
+    asyncpg = [ asyncpg ];
+    boto3 = [ boto3 ];
+    pika = [ pika ];
+    celery = [ celery ];
+    pymemcache = [ pymemcache ];
+    pymongo = [ pymongo ];
+    jwt = [ pyjwt ];
+    crypto = [ cryptography ];
+    elasticsearch = [ elasticsearch ];
+    paramiko = [ paramiko ];
+    mcp = [ mcp ];
+  };
+
+  pythonImportsCheck = [ "tripwire" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-grpc
+  ]
+  ++ lib.flatten (lib.attrValues finalAttrs.passthru.optional-dependencies);
+
+  disabledTests = [
+    "test_resolve_patches_resolver_instance"
+    "test_install_patches_with_handle_request_keeps_server_patch"
+    "test_import_tripwire_resolves"
+  ];
+
+  meta = {
+    description = "Pytest plugin for full-certainty test mocking";
+    homepage = "https://github.com/axiomantic/pytest-tripwire";
+    changelog = "https://github.com/axiomantic/pytest-tripwire/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624cbb6d9c27..177ca5bf0cd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16666,6 +16666,8 @@ self: super: with self; {
 
   pytest-trio = callPackage ../development/python-modules/pytest-trio { };
 
+  pytest-tripwire = callPackage ../development/python-modules/pytest-tripwire { };
+
   pytest-twisted = callPackage ../development/python-modules/pytest-twisted { };
 
   pytest-unmagic = callPackage ../development/python-modules/pytest-unmagic { };
