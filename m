From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.adbc-driver-sqlite: init at 1.11.0
Date: Tue, 23 Jun 2026 16:04:55 +0000
Message-ID: <534632.patch.9ce13a305000@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/9ce13a30500010a3f3fd67737f76efaa718f5e5c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adbc-driver-sqlite/default.nix            | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbc-driver-sqlite/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-sqlite/default.nix b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
new file mode 100644
index 000000000000..00816f444912
--- /dev/null
+++ b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  adbc-driver-manager,
+  importlib-resources,
+  arrow-adbc,
+
+  # tests
+  pytestCheckHook,
+  pandas,
+  pyarrow,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adbc-driver-sqlite";
+  version = "1.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "adbc_driver_sqlite";
+    inherit (finalAttrs) version;
+    hash = "sha256-pMa0liYQ981nzXVMQt104YosEfq+7JSIxVAdc65i3GI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    adbc-driver-manager
+    importlib-resources
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+    pyarrow
+  ];
+  env.ADBC_SQLITE_LIBRARY = "libadbc_driver_sqlite${stdenv.hostPlatform.extensions.sharedLibrary}";
+  preBuild = ''
+    cp ${lib.getLib arrow-adbc}/lib/$ADBC_SQLITE_LIBRARY .
+    chmod u+w $ADBC_SQLITE_LIBRARY
+  '';
+
+  pythonImportsCheck = [
+    "adbc_driver_sqlite"
+  ];
+
+  meta = {
+    description = "ADBC driver for working with SQLite";
+    homepage = "https://pypi.org/project/adbc-driver-sqlite";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58c2f075df0a..4a0e97ac53c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -85,6 +85,8 @@ self: super: with self; {
 
   adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
 
+  adbc-driver-sqlite = callPackage ../development/python-modules/adbc-driver-sqlite { };
+
   adblock = callPackage ../development/python-modules/adblock { };
 
   adbutils = callPackage ../development/python-modules/adbutils { };
