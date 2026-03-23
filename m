From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyaxencoapi: init at 1.0.6
Date: Mon, 23 Mar 2026 05:41:38 +0000
Message-ID: <502412.patch.096f4105082a@nixpkgs.nixlore.dev>
In-Reply-To: <502412@nixpkgs.nixlore.dev>
References: <502412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502412/commits/096f4105082ac3339c832c2f6dca644bbdcbbb9d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyaxencoapi/default.nix    | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyaxencoapi/default.nix

diff --git a/pkgs/development/python-modules/pyaxencoapi/default.nix b/pkgs/development/python-modules/pyaxencoapi/default.nix
new file mode 100644
index 000000000000..a03546fc4f42
--- /dev/null
+++ b/pkgs/development/python-modules/pyaxencoapi/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-socketio,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyaxencoapi";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AXENCO-FR";
+    repo = "ha-py-axenco-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Tr5HPNUrbpapOcI8pyKnN25RgXh5AokWGQCe3X4645g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    python-socketio
+  ]
+  ++ python-socketio.optional-dependencies.asyncio_client;
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyaxencoapi" ];
+
+  meta = {
+    description = "Async Python client for Axenco MyNeomitis REST/Websocket API";
+    homepage = "https://github.com/AXENCO-FR/ha-py-axenco-api";
+    changelog = "https://github.com/AXENCO-FR/ha-py-axenco-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 575cdbf09f0e..d469578a541c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13304,6 +13304,8 @@ self: super: with self; {
 
   pyavm = callPackage ../development/python-modules/pyavm { };
 
+  pyaxencoapi = callPackage ../development/python-modules/pyaxencoapi { };
+
   pyaxmlparser = callPackage ../development/python-modules/pyaxmlparser { };
 
   pybalboa = callPackage ../development/python-modules/pybalboa { };
