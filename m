From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.stackit-objectstorage: init at 1.4.0
Date: Fri, 26 Jun 2026 13:00:42 +0000
Message-ID: <535645.patch.904287afeb7d@nixpkgs.nixlore.dev>
In-Reply-To: <535645@nixpkgs.nixlore.dev>
References: <535645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535645/commits/904287afeb7d45c11a715238ca4f07940cc860ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STACKIT Object Storage API client for Python

https://github.com/stackitcloud/stackit-sdk-python
---
 .../stackit-objectstorage/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/stackit-objectstorage/default.nix

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
new file mode 100644
index 000000000000..499da6e5c652
--- /dev/null
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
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
+  pname = "stackit-objectstorage";
+  version = "1.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "stackit_objectstorage";
+    inherit (finalAttrs) version;
+    hash = "sha256-SjgStN4QKxmfBhcGqAKQn55TrpsIWHadW9cg+BTIvb4=";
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
+  pythonImportsCheck = [ "stackit.objectstorage" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "STACKIT Object Storage API client for Python";
+    homepage = "https://github.com/stackitcloud/stackit-sdk-python";
+    changelog = "https://github.com/stackitcloud/stackit-sdk-python/blob/services/objectstorage/v${finalAttrs.version}/services/objectstorage/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe4d4494cef0..8da86298f57e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19067,6 +19067,8 @@ self: super: with self; {
 
   stackit-iaas = callPackage ../development/python-modules/stackit-iaas { };
 
+  stackit-objectstorage = callPackage ../development/python-modules/stackit-objectstorage { };
+
   stackprinter = callPackage ../development/python-modules/stackprinter { };
 
   stamina = callPackage ../development/python-modules/stamina { };
