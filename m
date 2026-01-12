From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.py-key-value-aio: init at 0.3.0
Date: Mon, 12 Jan 2026 16:21:01 +0000
Message-ID: <479412.patch.f12ddd42d8c3@nixpkgs.nixlore.dev>
In-Reply-To: <479412@nixpkgs.nixlore.dev>
References: <479412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479412/commits/f12ddd42d8c32a05c3b8fcc1267f07ebcf916dfb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-key-value-aio/default.nix              | 194 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 196 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-key-value-aio/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
new file mode 100644
index 000000000000..fbfc67f3e665
--- /dev/null
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -0,0 +1,194 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  beartype,
+  py-key-value-shared,
+
+  # optional-dependencies
+  # memory
+  cachetools,
+  # disk
+  diskcache,
+  pathvalidate,
+  # filetree
+  aiofile,
+  anyio,
+  # redis
+  redis,
+  # mongodb
+  pymongo,
+  # valkey
+  # valkey-glide,
+  # vault
+  hvac,
+  # types-hvac,
+  # memcached
+  aiomcache,
+  # elasticsearch
+  elasticsearch,
+  aiohttp,
+  # dynamodb
+  aioboto3,
+  types-aiobotocore-dynamodb,
+  # keyring
+  keyring,
+  # keyring-linux
+  dbus-python,
+  # pydantic
+  pydantic,
+  # rocksdb
+  rocksdict,
+  # duckdb
+  duckdb,
+  pytz,
+  # wrappers-encryption
+  cryptography,
+
+  # tests
+  bson,
+  docker,
+  dirty-equals,
+  inline-snapshot,
+  py-key-value-shared-test,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-key-value-aio";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawgate";
+    repo = "py-key-value";
+    tag = finalAttrs.version;
+    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/key-value/key-value-aio";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "uv_build>=0.8.2,<0.9.0" \
+        "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    beartype
+    py-key-value-shared
+  ];
+
+  optional-dependencies = {
+    memory = [
+      cachetools
+    ];
+    disk = [
+      diskcache
+      pathvalidate
+    ];
+    filetree = [
+      aiofile
+      anyio
+    ];
+    redis = [
+      redis
+    ];
+    mongodb = [
+      pymongo
+    ];
+    valkey = [
+      # valkey-glide (unpackaged)
+    ];
+    vault = [
+      hvac
+      # types-hvac (unpackaged)
+    ];
+    memcached = [
+      aiomcache
+    ];
+    elasticsearch = [
+      elasticsearch
+      aiohttp
+    ];
+    dynamodb = [
+      aioboto3
+      types-aiobotocore-dynamodb
+    ];
+    keyring = [
+      keyring
+    ];
+    keyring-linux = [
+      keyring
+      dbus-python
+    ];
+    pydantic = [
+      pydantic
+    ];
+    rocksdb = [
+      rocksdict
+    ];
+    duckdb = [
+      duckdb
+      pytz
+    ];
+    wrappers-encryption = [
+      cryptography
+    ];
+  };
+
+  pythonImportsCheck = [ "key_value.aio" ];
+
+  nativeCheckInputs = [
+    bson
+    dirty-equals
+    docker
+    duckdb
+    inline-snapshot
+    py-key-value-shared-test
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.disk
+  ++ finalAttrs.passthru.optional-dependencies.dynamodb
+  ++ finalAttrs.passthru.optional-dependencies.elasticsearch
+  ++ finalAttrs.passthru.optional-dependencies.filetree
+  ++ finalAttrs.passthru.optional-dependencies.keyring
+  ++ finalAttrs.passthru.optional-dependencies.memcached
+  ++ finalAttrs.passthru.optional-dependencies.memory
+  ++ finalAttrs.passthru.optional-dependencies.mongodb
+  ++ finalAttrs.passthru.optional-dependencies.pydantic
+  ++ finalAttrs.passthru.optional-dependencies.redis
+  ++ finalAttrs.passthru.optional-dependencies.rocksdb
+  ++ finalAttrs.passthru.optional-dependencies.wrappers-encryption;
+
+  disabledTestPaths = [
+    # ModuleNotFoundError: No module named 'bson.codec_options'
+    "tests/stores/mongodb/test_mongodb.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # keyring.errors.PasswordSetError: Can't store password on keychain: (-61, 'Unknown Error')
+    "tests/stores/keyring/test_keyring.py"
+  ];
+
+  meta = {
+    description = "Async Key-Value";
+    homepage = "https://github.com/strawgate/py-key-value/tree/main/key-value/key-value-aio";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39ffa9228c5d..0d9207563800 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12812,6 +12812,8 @@ self: super: with self; {
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
+  py-key-value-aio = callPackage ../development/python-modules/py-key-value-aio { };
+
   py-key-value-shared = callPackage ../development/python-modules/py-key-value-shared { };
 
   py-key-value-shared-test = callPackage ../development/python-modules/py-key-value-shared-test { };
