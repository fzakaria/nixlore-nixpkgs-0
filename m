From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.pydantic-graph: init at 1.70.0
Date: Wed, 18 Mar 2026 20:33:15 +0000
Message-ID: <501138.patch.935f6b4e926c@nixpkgs.nixlore.dev>
In-Reply-To: <501138@nixpkgs.nixlore.dev>
References: <501138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501138/commits/935f6b4e926c430f9f2e9b7be4edc5b523b018d9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-graph/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-graph/default.nix

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
new file mode 100644
index 000000000000..5e169ea7ad97
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  httpx,
+  logfire-api,
+  pydantic,
+  typing-inspection,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-graph";
+  version = "1.70.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic-ai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eG+v5/v8PxGjTVdUcrwhWfIWHFXwNOLMFHsNK9zH7Wo=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/pydantic_graph";
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    httpx
+    logfire-api
+    pydantic
+    typing-inspection
+  ];
+
+  pythonImportsCheck = [
+    "pydantic_graph"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "GenAI Agent Framework, the Pydantic way";
+    homepage = "https://github.com/pydantic/pydantic-ai";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 532813458f9d..04c4ad4095b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13503,6 +13503,8 @@ self: super: with self; {
 
   pydantic-extra-types = callPackage ../development/python-modules/pydantic-extra-types { };
 
+  pydantic-graph = callPackage ../development/python-modules/pydantic-graph { };
+
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
