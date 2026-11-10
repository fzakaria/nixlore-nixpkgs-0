From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.es-client_8: init at 8.19.5
Date: Tue, 10 Nov 2026 14:22:52 +0000
Message-ID: <586139.patch.ff9d9fcb6d09@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139/commits/ff9d9fcb6d095b2b27f0432a0321f6991d21dc32
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elasticsearch-curator/package.nix      |  2 +-
 .../python-modules/es-client/8.nix            | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/es-client/8.nix

diff --git a/pkgs/by-name/el/elasticsearch-curator/package.nix b/pkgs/by-name/el/elasticsearch-curator/package.nix
index 6d998cf6eeb6..9073be603cc0 100644
--- a/pkgs/by-name/el/elasticsearch-curator/package.nix
+++ b/pkgs/by-name/el/elasticsearch-curator/package.nix
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     click
     ecs-logging
     elasticsearch8
-    es-client
+    es-client_8
     pyyaml
     six
     voluptuous
diff --git a/pkgs/development/python-modules/es-client/8.nix b/pkgs/development/python-modules/es-client/8.nix
new file mode 100644
index 000000000000..002d01a81bb7
--- /dev/null
+++ b/pkgs/development/python-modules/es-client/8.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  click,
+  cryptography,
+  dotmap,
+  ecs-logging,
+  elastic-transport,
+  elasticsearch8,
+  fetchFromGitHub,
+  hatchling,
+  mock,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  tiered-debug,
+  voluptuous,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "es-client";
+  version = "8.19.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "untergeek";
+    repo = "es_client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v/VJi+GtgwPOtMDsQOCFw3dsMtgY5zQnvPMEx70cv8U=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
+    certifi
+    click
+    cryptography
+    dotmap
+    ecs-logging
+    elastic-transport
+    elasticsearch8
+    pyyaml
+    tiered-debug
+    voluptuous
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytest-asyncio
+    pytestCheckHook
+    requests
+  ];
+
+  pythonImportsCheck = [ "es_client" ];
+
+  disabledTestPaths = [
+    "tests/integration"
+    "tests/unit/test_helpers_logging_new.py::TestJSONFormatter::test_format"
+  ];
+
+  meta = {
+    description = "Module for building Elasticsearch client objects";
+    homepage = "https://github.com/untergeek/es_client";
+    changelog = "https://github.com/untergeek/es_client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..44b1efcd4f53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5697,6 +5697,8 @@ self: super: with self; {
 
   es-client = callPackage ../development/python-modules/es-client { };
 
+  es-client_8 = callPackage ../development/python-modules/es-client/8.nix { };
+
   escapism = callPackage ../development/python-modules/escapism { };
 
   eseries = callPackage ../development/python-modules/eseries { };
