From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.stackit-iaas: init at 1.4.0
Date: Fri, 26 Jun 2026 13:00:41 +0000
Message-ID: <535645.patch.b8cfd14d25f0@nixpkgs.nixlore.dev>
In-Reply-To: <535645@nixpkgs.nixlore.dev>
References: <535645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535645/commits/b8cfd14d25f0c2edf65cc6766519ab4a218b3e97
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STACKIT IaaS API client for Python

https://github.com/stackitcloud/stackit-sdk-python
---
 .../python-modules/stackit-iaas/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/stackit-iaas/default.nix

diff --git a/pkgs/development/python-modules/stackit-iaas/default.nix b/pkgs/development/python-modules/stackit-iaas/default.nix
new file mode 100644
index 000000000000..580cf78b99de
--- /dev/null
+++ b/pkgs/development/python-modules/stackit-iaas/default.nix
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
+  pname = "stackit-iaas";
+  version = "1.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "stackit_iaas";
+    inherit (finalAttrs) version;
+    hash = "sha256-k1I7I0QjUMfr79kSlIXEwqU59pSpw2oPjt+rqYYgV+o=";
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
+  pythonImportsCheck = [ "stackit.iaas" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "STACKIT IaaS API client for Python";
+    homepage = "https://github.com/stackitcloud/stackit-sdk-python";
+    changelog = "https://github.com/stackitcloud/stackit-sdk-python/blob/services/iaas/v${finalAttrs.version}/services/iaas/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2013e1c07c85..fe4d4494cef0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19065,6 +19065,8 @@ self: super: with self; {
 
   stackit-core = callPackage ../development/python-modules/stackit-core { };
 
+  stackit-iaas = callPackage ../development/python-modules/stackit-iaas { };
+
   stackprinter = callPackage ../development/python-modules/stackprinter { };
 
   stamina = callPackage ../development/python-modules/stamina { };
