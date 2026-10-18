From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harlequin-mysql: init at 1.4.0
Date: Sun, 18 Oct 2026 20:35:21 +0000
Message-ID: <575743.patch.5fee721c0494@nixpkgs.nixlore.dev>
In-Reply-To: <575743@nixpkgs.nixlore.dev>
References: <575743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575743/commits/5fee721c0494cbe365988f1bb6a67392cad9c7b7
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix         |  2 +
 .../harlequin-mysql/default.nix               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/harlequin-mysql/default.nix

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index acfedcc450a5..404de1c7c441 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -9,6 +9,7 @@
   writableTmpDirAsHomeHook,
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
+  withMysqlAdapter ? true,
   withOdbcAdapter ? true,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -62,6 +63,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
     ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ]
+    ++ lib.optionals withMysqlAdapter [ harlequin-mysql ]
     ++ lib.optionals withOdbcAdapter [ harlequin-odbc ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
new file mode 100644
index 000000000000..6f0a9f1a4abd
--- /dev/null
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  hatchling,
+  duckdb,
+  mysql-connector-python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "harlequin-mysql";
+  version = "1.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "harlequin-mysql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iaVVYRLWnuwH2huEW/mpzN+BD36S8tdPxWvupwUsxY0=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  # harlequin loads this adapter as a plugin, so depending on harlequin would
+  # create a cycle, as harlequin can depend on this package.
+  pythonRemoveDeps = [
+    "harlequin"
+  ];
+
+  # The requirement is <10, but nixpkgs only ships newer major versions.
+  pythonRelaxDeps = [
+    "mysql-connector-python"
+  ];
+
+  dependencies = [
+    mysql-connector-python
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    duckdb
+  ];
+
+  # The test suite needs harlequin (removed above) and a live MySQL server.
+  doCheck = false;
+
+  meta = {
+    description = "A Harlequin adapter for MySQL and MariaDB";
+    homepage = "https://github.com/tconbeer/harlequin-mysql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      c4patino
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..372fa2c57860 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7547,6 +7547,8 @@ self: super: with self; {
 
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
+  harlequin-mysql = callPackage ../development/python-modules/harlequin-mysql { };
+
   harlequin-odbc = callPackage ../development/python-modules/harlequin-odbc { };
 
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
