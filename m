From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.adbc-driver-bigquery: remove
Date: Mon, 03 Aug 2026 08:05:12 +0000
Message-ID: <548715.patch.25ca98ee7bec@nixpkgs.nixlore.dev>
In-Reply-To: <548715@nixpkgs.nixlore.dev>
References: <548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548715/commits/25ca98ee7becbb934484b7b9aa2849fe1bae0818
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/apache/arrow-adbc/pull/4273
- https://github.com/apache/arrow-adbc/issues/4593
---
 .../adbc-driver-bigquery/default.nix          | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/adbc-driver-bigquery/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-bigquery/default.nix b/pkgs/development/python-modules/adbc-driver-bigquery/default.nix
deleted file mode 100644
index 158c42af594d..000000000000
--- a/pkgs/development/python-modules/adbc-driver-bigquery/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchPypi,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  adbc-driver-manager,
-  importlib-resources,
-  arrow-adbc,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "adbc-driver-bigquery";
-  version = "1.11.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchPypi {
-    pname = "adbc_driver_bigquery";
-    inherit (finalAttrs) version;
-    hash = "sha256-N/wqkN/sH3Qbx0db31DHRMItBewTXQhYk0EXkSwGB34=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    adbc-driver-manager
-    importlib-resources
-  ];
-
-  # Tests don't work - they require an unknown pytest fixture `bigquery_auth_type`
-  doCheck = false;
-
-  env.ADBC_BIGQUERY_LIBRARY = "libadbc_driver_bigquery${stdenv.hostPlatform.extensions.sharedLibrary}";
-  preBuild = ''
-    cp ${lib.getLib arrow-adbc}/lib/$ADBC_BIGQUERY_LIBRARY .
-    chmod u+w $ADBC_BIGQUERY_LIBRARY
-  '';
-
-  pythonImportsCheck = [
-    "adbc_driver_bigquery"
-  ];
-
-  meta = {
-    description = "ADBC driver for working with BigQuery";
-    homepage = "https://pypi.org/project/adbc-driver-bigquery";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b9e1bc0722a2..8c58814ac1fe 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -77,6 +77,7 @@ mapAliases {
   # keep-sorted start case=no numeric=yes
   abjad = throw "'abjad' was removed due to lack of maintenance"; # Added 2026-03-24
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
+  adbc-driver-bigquery = throw "'adbc-driver-bigquery' has been removed due to being archived upstream"; # added 2026-08-05
   advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
   aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6b03ec5ba0..4f054c6fad83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -85,8 +85,6 @@ self: super: with self; {
 
   adb-shell = callPackage ../development/python-modules/adb-shell { };
 
-  adbc-driver-bigquery = callPackage ../development/python-modules/adbc-driver-bigquery { };
-
   adbc-driver-flightsql = callPackage ../development/python-modules/adbc-driver-flightsql { };
 
   adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
