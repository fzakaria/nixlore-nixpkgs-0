From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.adbc-driver-snowflake: remove
Date: Mon, 03 Aug 2026 08:05:13 +0000
Message-ID: <548715.patch.a0e1d0831e0d@nixpkgs.nixlore.dev>
In-Reply-To: <548715@nixpkgs.nixlore.dev>
References: <548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548715/commits/a0e1d0831e0dbc39388cb81b09d7303b4e7d210f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/apache/arrow-adbc/pull/4282
- https://github.com/apache/arrow-adbc/issues/4593
---
 .../adbc-driver-snowflake/default.nix         | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/adbc-driver-snowflake/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-snowflake/default.nix b/pkgs/development/python-modules/adbc-driver-snowflake/default.nix
deleted file mode 100644
index 4ab406a46ef8..000000000000
--- a/pkgs/development/python-modules/adbc-driver-snowflake/default.nix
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
-  pname = "adbc-driver-snowflake";
-  version = "1.11.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchPypi {
-    pname = "adbc_driver_snowflake";
-    inherit (finalAttrs) version;
-    hash = "sha256-f85UrnVAxsY6rWzJ7CeVoFZHzBR8ivQcor1OlUVejq4=";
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
-  # Tests don't work - they require an unknown pytest fixture `snowflake`
-  doCheck = false;
-
-  env.ADBC_SNOWFLAKE_LIBRARY = "libadbc_driver_snowflake${stdenv.hostPlatform.extensions.sharedLibrary}";
-  preBuild = ''
-    cp ${lib.getLib arrow-adbc}/lib/$ADBC_SNOWFLAKE_LIBRARY .
-    chmod u+w $ADBC_SNOWFLAKE_LIBRARY
-  '';
-
-  pythonImportsCheck = [
-    "adbc_driver_snowflake"
-  ];
-
-  meta = {
-    description = "ADBC driver for working with Snowflake";
-    homepage = "https://pypi.org/project/adbc-driver-snowflake";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8c58814ac1fe..262337df9295 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -78,6 +78,7 @@ mapAliases {
   abjad = throw "'abjad' was removed due to lack of maintenance"; # Added 2026-03-24
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
   adbc-driver-bigquery = throw "'adbc-driver-bigquery' has been removed due to being archived upstream"; # added 2026-08-05
+  adbc-driver-snowflake = throw "'adbc-driver-snowflake' has been removed due to being archived upstream"; # added 2026-08-05
   advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
   aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f054c6fad83..a2c24c9d55ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -91,8 +91,6 @@ self: super: with self; {
 
   adbc-driver-postgresql = callPackage ../development/python-modules/adbc-driver-postgresql { };
 
-  adbc-driver-snowflake = callPackage ../development/python-modules/adbc-driver-snowflake { };
-
   adbc-driver-sqlite = callPackage ../development/python-modules/adbc-driver-sqlite { };
 
   adblock = callPackage ../development/python-modules/adblock { };
