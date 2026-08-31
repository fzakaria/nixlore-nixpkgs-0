From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stackit-ske: init at 1.13.0
Date: Mon, 31 Aug 2026 07:48:11 +0000
Message-ID: <558281.patch.0b84f7d25ee5@nixpkgs.nixlore.dev>
In-Reply-To: <558281@nixpkgs.nixlore.dev>
References: <558281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558281/commits/0b84f7d25ee57311894ca9f05adc934403d87e3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STACKIT Cluster API client for Python

https://github.com/stackitcloud/stackit-sdk-python
---
 .../python-modules/stackit-ske/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/stackit-ske/default.nix

diff --git a/pkgs/development/python-modules/stackit-ske/default.nix b/pkgs/development/python-modules/stackit-ske/default.nix
new file mode 100644
index 000000000000..559590f0ea86
--- /dev/null
+++ b/pkgs/development/python-modules/stackit-ske/default.nix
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
+  pname = "stackit-ske";
+  version = "1.13.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "stackit_ske";
+    inherit (finalAttrs) version;
+    hash = "sha256-Bo/i/BVkEDSJWi3VVZY6hDiQ1sygFgywQ0NQ8gX28Eg=";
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
+  pythonImportsCheck = [ "stackit.ske" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "STACKIT Cluster API client for Python";
+    homepage = "https://github.com/stackitcloud/stackit-sdk-python";
+    changelog = "https://github.com/stackitcloud/stackit-sdk-python/blob/services/ske/v${finalAttrs.version}/services/objectstorage/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e43af1135c57..451eb04d30b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19808,6 +19808,8 @@ self: super: with self; {
 
   stackit-resourcemanager = callPackage ../development/python-modules/stackit-resourcemanager { };
 
+  stackit-ske = callPackage ../development/python-modules/stackit-ske { };
+
   stackprinter = callPackage ../development/python-modules/stackprinter { };
 
   stamina = callPackage ../development/python-modules/stamina { };
