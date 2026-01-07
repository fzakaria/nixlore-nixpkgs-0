From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.py-key-value-aio: init at 0.3.0
Date: Wed, 07 Jan 2026 10:04:59 +0000
Message-ID: <477688.patch.75b31f829e2e@nixpkgs.nixlore.dev>
In-Reply-To: <477688@nixpkgs.nixlore.dev>
References: <477688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477688/commits/75b31f829e2edd536f548fdfc0f65072fe8afc21
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-key-value-aio/default.nix              | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-key-value-aio/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
new file mode 100644
index 000000000000..3ae8aeeff74f
--- /dev/null
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -0,0 +1,123 @@
+{
+  aioboto3,
+  aiofile,
+  aiohttp,
+  aiomcache,
+  anyio,
+  beartype,
+  buildPythonPackage,
+  cachetools,
+  cryptography,
+  dbus-python,
+  dirty-equals,
+  diskcache,
+  docker,
+  duckdb,
+  elasticsearch,
+  fetchFromGitHub,
+  inline-snapshot,
+  keyring,
+  lib,
+  pathvalidate,
+  pydantic,
+  pymongo,
+  py-key-value-shared,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+  pytz,
+  redis,
+  types-aiobotocore-dynamodb,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "py-key-value-aio";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawgate";
+    repo = "py-key-value";
+    tag = version;
+    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
+  };
+
+  sourceRoot = "${src.name}/key-value/key-value-aio";
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    beartype
+    py-key-value-shared
+  ];
+
+  optional-dependencies = {
+    disk = [
+      diskcache
+      pathvalidate
+    ];
+    duckdb = [
+      duckdb
+      pytz
+    ];
+    dynamodb = [
+      aioboto3
+      types-aiobotocore-dynamodb
+    ];
+    elasticsearch = [
+      aiohttp
+      elasticsearch
+    ];
+    filetree = [
+      aiofile
+      anyio
+    ];
+    keyring = [ keyring ];
+    keyring-linux = [
+      dbus-python
+      keyring
+    ];
+    memcached = [ aiomcache ];
+    memory = [ cachetools ];
+    mongodb = [ pymongo ];
+    pydantic = [ pydantic ];
+    redis = [ redis ];
+    wrappers-encryption = [ cryptography ];
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.2,<0.9.0" "uv_build"
+  '';
+
+  nativeCheckInputs = [
+    aiofile
+    aiomcache
+    anyio
+    cachetools
+    dirty-equals
+    diskcache
+    docker
+    inline-snapshot
+    pathvalidate
+    pydantic
+    pytestCheckHook
+    pytest-asyncio
+    pytest-xdist
+  ];
+
+  disabledTestPaths = [
+    # Require key_value.shared_test module
+    "tests/stores"
+  ];
+
+  pythonImportsCheck = [ "key_value.aio" ];
+
+  meta = {
+    description = "Async key-value store library";
+    homepage = "https://strawgate.com/py-key-value/";
+    changelog = "https://github.com/strawgate/py-key-value/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05522cd59d78..2dc38d4e607a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12802,6 +12802,8 @@ self: super: with self; {
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
+  py-key-value-aio = callPackage ../development/python-modules/py-key-value-aio { };
+
   py-key-value-shared = callPackage ../development/python-modules/py-key-value-shared { };
 
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
