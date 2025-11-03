From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.beanie: init at 2.0.1
Date: Mon, 03 Nov 2025 12:07:16 +0000
Message-ID: <458085.patch.a10c26c9abb3@nixpkgs.nixlore.dev>
In-Reply-To: <458085@nixpkgs.nixlore.dev>
References: <458085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458085/commits/a10c26c9abb398b5c475bdad0de43167cd88cd08
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanie/default.nix         | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/beanie/default.nix

diff --git a/pkgs/development/python-modules/beanie/default.nix b/pkgs/development/python-modules/beanie/default.nix
new file mode 100644
index 000000000000..8a08881a6a54
--- /dev/null
+++ b/pkgs/development/python-modules/beanie/default.nix
@@ -0,0 +1,95 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  flit-core,
+
+  # dependencies
+  click,
+  lazy-model,
+  pydantic,
+  pymongo,
+  typing-extensions,
+
+  # test dependencies
+  asgi-lifespan,
+  dnspython,
+  fastapi,
+  httpx,
+  pydantic-extra-types,
+  pydantic-settings,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "beanie";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BeanieODM";
+    repo = "beanie";
+    tag = finalAttrs.version;
+    hash = "sha256-SakJvkewlCjMp5PVwletJhvebmdgzIBDlI8GnJLrxl4=";
+  };
+
+  postPatch = ''
+    # `pytest-cov` supports Python 3.13 from v7.0.0 which isn't in nixpkgs yet
+    substituteInPlace pyproject.toml \
+      --replace-fail 'addopts = "--cov"' ""
+  '';
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    click
+    lazy-model
+    pydantic
+    pymongo
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    aws = pymongo.optional-dependencies.aws;
+    encryption = pymongo.optional-dependencies.encryption;
+    gssapi = pymongo.optional-dependencies.gssapi;
+    ocsp = pymongo.optional-dependencies.ocsp;
+    snappy = pymongo.optional-dependencies.snappy;
+    zstd = pymongo.optional-dependencies.zstd;
+  };
+
+  pythonRelaxDeps = [
+    "lazy-model"
+  ];
+
+  pythonImportsCheck = [ "beanie" ];
+
+  disabledTestPaths = [
+    # touches network
+    "tests/fastapi"
+    "tests/migrations"
+    "tests/odm"
+  ];
+
+  nativeCheckInputs = [
+    asgi-lifespan
+    dnspython
+    fastapi
+    httpx
+    pydantic-extra-types
+    pydantic-settings
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ pydantic.optional-dependencies.email;
+
+  meta = {
+    changelog = "https://beanie-odm.dev/changelog";
+    description = "Asynchronous Python ODM for MongoDB";
+    homepage = "https://beanie-odm.dev";
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f346785da47d..9248f1c0c59d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1892,6 +1892,8 @@ self: super: with self; {
 
   beanhub-inbox = callPackage ../development/python-modules/beanhub-inbox { };
 
+  beanie = callPackage ../development/python-modules/beanie { };
+
   beanquery = callPackage ../development/python-modules/beanquery { };
 
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };
