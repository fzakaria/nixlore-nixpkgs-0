From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.adbc-driver-flightsql: init at 1.11.0
Date: Tue, 23 Jun 2026 16:04:57 +0000
Message-ID: <534632.patch.79b2a3cd2d86@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/79b2a3cd2d860f25fe18a9e9611dbd153d01ba66
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adbc-driver-flightsql/default.nix         | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbc-driver-flightsql/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-flightsql/default.nix b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
new file mode 100644
index 000000000000..92bcbe9a991c
--- /dev/null
+++ b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
@@ -0,0 +1,56 @@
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
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adbc-driver-flightsql";
+  version = "1.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "adbc_driver_flightsql";
+    inherit (finalAttrs) version;
+    hash = "sha256-dfcD7vGBLDky5fRkPF4htWkLI99+CeiLcn95UqpVnyo=";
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
+  # Tests require several unknown pytest fixtures such as `dremio` & `test_dbapi`
+  doCheck = false;
+
+  env.ADBC_FLIGHTSQL_LIBRARY = "libadbc_driver_flightsql${stdenv.hostPlatform.extensions.sharedLibrary}";
+  preBuild = ''
+    cp ${lib.getLib arrow-adbc}/lib/$ADBC_FLIGHTSQL_LIBRARY .
+    chmod u+w $ADBC_FLIGHTSQL_LIBRARY
+  '';
+
+  pythonImportsCheck = [
+    "adbc_driver_flightsql"
+  ];
+
+  meta = {
+    description = "ADBC driver for working with Apache Arrow Flight SQL";
+    homepage = "https://pypi.org/project/adbc-driver-flightsql";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 750a23ad7243..a3bf0f6cb180 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -83,6 +83,8 @@ self: super: with self; {
 
   adb-shell = callPackage ../development/python-modules/adb-shell { };
 
+  adbc-driver-flightsql = callPackage ../development/python-modules/adbc-driver-flightsql { };
+
   adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
 
   adbc-driver-snowflake = callPackage ../development/python-modules/adbc-driver-snowflake { };
