From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dataclass-click: init at 1.0.4
Date: Mon, 11 Aug 2025 17:04:51 +0000
Message-ID: <432872.patch.acf12f71c096@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872/commits/acf12f71c096f54dea47254e8dceea964347343b
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dataclass-click/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataclass-click/default.nix

diff --git a/pkgs/development/python-modules/dataclass-click/default.nix b/pkgs/development/python-modules/dataclass-click/default.nix
new file mode 100644
index 000000000000..df48444dc788
--- /dev/null
+++ b/pkgs/development/python-modules/dataclass-click/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchPypi,
+  poetry-core,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "dataclass-click";
+  version = "1.0.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "dataclass_click";
+    inherit version;
+    hash = "sha256-EOfeY43Z5orpq9UIb2HY3e5CsYc6cPX9n9IWeFavrBE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ click ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dataclass_click" ];
+
+  meta = {
+    description = "Use PEP 593 annotations to define Click options and arguments";
+    homepage = "https://github.com/couling/dataclass-click";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bdim404 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34f5b3f1dfa9..e6273f1e3dac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3976,6 +3976,8 @@ self: super: with self; {
 
   databricks-sql-connector = callPackage ../development/python-modules/databricks-sql-connector { };
 
+  dataclass-click = callPackage ../development/python-modules/dataclass-click { };
+
   dataclass-csv = callPackage ../development/python-modules/dataclass-csv { };
 
   dataclass-factory = callPackage ../development/python-modules/dataclass-factory { };
