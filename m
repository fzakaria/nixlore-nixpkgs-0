From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.adbc-driver-bigquery: init at 1.11.0
Date: Tue, 23 Jun 2026 16:04:58 +0000
Message-ID: <534632.patch.445b1dab912a@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/445b1dab912ac1288be7a862b38e84cc0e67d5ee
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adbc-driver-bigquery/default.nix          | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbc-driver-bigquery/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-bigquery/default.nix b/pkgs/development/python-modules/adbc-driver-bigquery/default.nix
new file mode 100644
index 000000000000..158c42af594d
--- /dev/null
+++ b/pkgs/development/python-modules/adbc-driver-bigquery/default.nix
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
+  pname = "adbc-driver-bigquery";
+  version = "1.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "adbc_driver_bigquery";
+    inherit (finalAttrs) version;
+    hash = "sha256-N/wqkN/sH3Qbx0db31DHRMItBewTXQhYk0EXkSwGB34=";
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
+  # Tests don't work - they require an unknown pytest fixture `bigquery_auth_type`
+  doCheck = false;
+
+  env.ADBC_BIGQUERY_LIBRARY = "libadbc_driver_bigquery${stdenv.hostPlatform.extensions.sharedLibrary}";
+  preBuild = ''
+    cp ${lib.getLib arrow-adbc}/lib/$ADBC_BIGQUERY_LIBRARY .
+    chmod u+w $ADBC_BIGQUERY_LIBRARY
+  '';
+
+  pythonImportsCheck = [
+    "adbc_driver_bigquery"
+  ];
+
+  meta = {
+    description = "ADBC driver for working with BigQuery";
+    homepage = "https://pypi.org/project/adbc-driver-bigquery";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3bf0f6cb180..a57a524745b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -83,6 +83,8 @@ self: super: with self; {
 
   adb-shell = callPackage ../development/python-modules/adb-shell { };
 
+  adbc-driver-bigquery = callPackage ../development/python-modules/adbc-driver-bigquery { };
+
   adbc-driver-flightsql = callPackage ../development/python-modules/adbc-driver-flightsql { };
 
   adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
