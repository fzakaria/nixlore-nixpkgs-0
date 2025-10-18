From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastapi-azure-auth: init at 5.2.0
Date: Sat, 18 Oct 2025 22:13:08 +0000
Message-ID: <453343.patch.5a007e5ec43e@nixpkgs.nixlore.dev>
In-Reply-To: <453343@nixpkgs.nixlore.dev>
References: <453343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453343/commits/5a007e5ec43e724e52c8afbfd6f7161a2d1fbb6c
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fastapi-azure-auth/default.nix            | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-azure-auth/default.nix

diff --git a/pkgs/development/python-modules/fastapi-azure-auth/default.nix b/pkgs/development/python-modules/fastapi-azure-auth/default.nix
new file mode 100644
index 000000000000..5062878fdd63
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-azure-auth/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  cryptography,
+  fastapi,
+  httpx,
+  pyjwt,
+
+  # nativeCheckInputs
+  asgi-lifespan,
+  openapi-spec-validator,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-freezer,
+  pytest-mock,
+  pytest-socket,
+  pydantic-settings,
+  respx,
+  uvicorn,
+}:
+buildPythonPackage rec {
+  pname = "fastapi-azure-auth";
+  version = "5.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "intility";
+    repo = "fastapi-azure-auth";
+    tag = version;
+    hash = "sha256-UHHYrorEUp18QQKOLg0k9o5jaRdkEchBAaOR6D7a/TU=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    cryptography
+    fastapi
+    httpx
+    pyjwt
+  ];
+
+  pythonImportsCheck = [
+    "fastapi_azure_auth"
+  ];
+
+  nativeCheckInputs = [
+    asgi-lifespan
+    openapi-spec-validator
+    pytestCheckHook
+    pydantic-settings
+    pytest-asyncio
+    pytest-freezer
+    pytest-mock
+    pytest-socket
+    respx
+    uvicorn
+  ];
+
+  # export all vars from the test env file
+  preCheck = ''
+    set -o allexport
+    source $src/tests/.env.test
+    set +o allexport
+  '';
+
+  disabledTests = [
+    # rely on old httpx interfaces
+    "test_openapi_schema"
+    "test_http_error_old_config_found[asyncio]"
+    "test_http_error_old_config_found[trio]"
+  ];
+
+  disabledTestPaths = [
+    # rely on old httpx interfaces
+    "tests/multi_tenant/test_multi_tenant.py"
+    "tests/multi_tenant_b2c/test_multi_tenant.py"
+    "tests/single_tenant/test_single_tenant.py"
+  ];
+
+  meta = {
+    description = "FastAPI compatible middleware to authenticate using Azure Entra ID";
+    homepage = "https://github.com/intility/fastapi-azure-auth";
+    changelog = "https://github.com/intility/fastapi-azure-auth/releases/tag/${src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ parthiv-krishna ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 620c8b990268..e8cf81f61d2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5063,6 +5063,8 @@ self: super: with self; {
 
   fastapi = callPackage ../development/python-modules/fastapi { };
 
+  fastapi-azure-auth = callPackage ../development/python-modules/fastapi-azure-auth { };
+
   fastapi-cli = callPackage ../development/python-modules/fastapi-cli { };
 
   fastapi-github-oidc = callPackage ../development/python-modules/fastapi-github-oidc { };
