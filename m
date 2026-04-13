From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.json-handler-registry: init at 1.5.1
Date: Mon, 13 Apr 2026 00:26:59 +0000
Message-ID: <509421.patch.7b981585608d@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/7b981585608da1d0f6571a105d21a6fd58daa14c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Registry for JSON handlers

https://bitbucket.org/massultidev/json-handler-registry
---
 .../json-handler-registry/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/json-handler-registry/default.nix

diff --git a/pkgs/development/python-modules/json-handler-registry/default.nix b/pkgs/development/python-modules/json-handler-registry/default.nix
new file mode 100644
index 000000000000..f3eedf0565ea
--- /dev/null
+++ b/pkgs/development/python-modules/json-handler-registry/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  dataclasses-json,
+  fetchFromBitbucket,
+  pytest-mock,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "json-handler-registry";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromBitbucket {
+    owner = "massultidev";
+    repo = "json-handler-registry";
+    tag = finalAttrs.version;
+    hash = "sha256-oB2zsA6H1D27m87+mBKCDaN/kuxtc74RY29zSXovBKU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    dataclasses-json
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "json_handler_registry" ];
+
+  meta = {
+    description = "Registry for JSON handlers";
+    homepage = "https://bitbucket.org/massultidev/json-handler-registry";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19766c3d076b..2659c6281b80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7951,6 +7951,8 @@ self: super: with self; {
 
   json-flatten = callPackage ../development/python-modules/json-flatten { };
 
+  json-handler-registry = callPackage ../development/python-modules/json-handler-registry { };
+
   json-home-client = callPackage ../development/python-modules/json-home-client { };
 
   json-logging = callPackage ../development/python-modules/json-logging { };
