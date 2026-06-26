From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.stackit-resourcemanager: init at 0.8.0
Date: Fri, 26 Jun 2026 13:00:43 +0000
Message-ID: <535645.patch.b7ddb52e4e7d@nixpkgs.nixlore.dev>
In-Reply-To: <535645@nixpkgs.nixlore.dev>
References: <535645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535645/commits/b7ddb52e4e7dd03dba8590802b25087536b29619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STACKIT Resource Manager API client for Python

https://github.com/stackitcloud/stackit-sdk-python
---
 .../stackit-resourcemanager/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/stackit-resourcemanager/default.nix

diff --git a/pkgs/development/python-modules/stackit-resourcemanager/default.nix b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
new file mode 100644
index 000000000000..797ab9845688
--- /dev/null
+++ b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  nix-update-script,
+  pydantic,
+  python-dateutil,
+  requests,
+  stackit-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stackit-resourcemanager";
+  version = "0.8.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "stackit_resourcemanager";
+    inherit (finalAttrs) version;
+    hash = "sha256-9EVCvqtBMIV/Wn9GXPAt7+72V732PBvusxAvC6PAA/4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pydantic
+    python-dateutil
+    requests
+    stackit-core
+  ];
+
+  pythonImportsCheck = [ "stackit.resourcemanager" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "STACKIT Resource Manager API client for Python";
+    homepage = "https://github.com/stackitcloud/stackit-sdk-python";
+    changelog = "https://github.com/stackitcloud/stackit-sdk-python/blob/services/resourcemanager/v${finalAttrs.version}/services/resourcemanager/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8da86298f57e..9d69c24741f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19069,6 +19069,8 @@ self: super: with self; {
 
   stackit-objectstorage = callPackage ../development/python-modules/stackit-objectstorage { };
 
+  stackit-resourcemanager = callPackage ../development/python-modules/stackit-resourcemanager { };
+
   stackprinter = callPackage ../development/python-modules/stackprinter { };
 
   stamina = callPackage ../development/python-modules/stamina { };
