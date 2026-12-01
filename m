From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/87] python3Packages.busylib: init at 2.6.1
Date: Tue, 01 Dec 2026 15:28:22 +0000
Message-ID: <596149.patch.4e58fbe22a54@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/4e58fbe22a54a660cd4d108201813aa84f979747
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/busylib/default.nix        | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/busylib/default.nix

diff --git a/pkgs/development/python-modules/busylib/default.nix b/pkgs/development/python-modules/busylib/default.nix
new file mode 100644
index 000000000000..d6f1bb3c1da9
--- /dev/null
+++ b/pkgs/development/python-modules/busylib/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx2,
+  pillow,
+  protobuf,
+  pydantic,
+  pydantic-extra-types,
+  pydantic-settings,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  typing-extensions,
+  websockets,
+  zeroconf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "busylib";
+  version = "2.6.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "busy-app";
+    repo = "busylib-py";
+    tag = finalAttrs.version;
+    hash = "sha256-Sg7Z3vbvF5zrNnemsUAWldc5v43VfatT4uhVXf8e9w0=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    httpx2
+    protobuf
+    pydantic
+    pydantic-extra-types
+    pydantic-settings
+    typing-extensions
+    websockets
+    zeroconf
+  ];
+
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    media = [ pillow ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.aiohttp
+  ++ finalAttrs.passthru.optional-dependencies.media;
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "busylib" ];
+
+  meta = {
+    description = "Python library for Busy Bar API";
+    homepage = "https://github.com/busy-app/busylib-py";
+    changelog = "https://github.com/busy-app/busylib-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..9aa9ff53f020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2840,6 +2840,8 @@ self: super: with self; {
 
   burner-redis = callPackage ../development/python-modules/burner-redis { };
 
+  busylib = callPackage ../development/python-modules/busylib { };
+
   busylight-core = callPackage ../development/python-modules/busylight-core { };
 
   busylight-for-humans = callPackage ../development/python-modules/busylight-for-humans { };
