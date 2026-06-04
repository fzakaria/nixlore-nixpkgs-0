From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.harlequin-odbc: init at 0.4.0
Date: Thu, 04 Jun 2026 00:25:15 +0000
Message-ID: <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
In-Reply-To: <527799@nixpkgs.nixlore.dev>
References: <527799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527799/commits/dcddc57e1545f8db3bf40eb107b5df7a1a9d6d0d
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/harlequin-odbc/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/harlequin-odbc/default.nix

diff --git a/pkgs/development/python-modules/harlequin-odbc/default.nix b/pkgs/development/python-modules/harlequin-odbc/default.nix
new file mode 100644
index 000000000000..dbaa4a720fc1
--- /dev/null
+++ b/pkgs/development/python-modules/harlequin-odbc/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  hatchling,
+  duckdb,
+  pyodbc,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "harlequin-odbc";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "harlequin-odbc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U0z7fgBzdL+PRhll6AH4DziqY26kVYA4qkOEbZbWF1g=";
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
+  dependencies = [
+    pyodbc
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    duckdb
+  ];
+
+  # The test suite needs harlequin (removed above) and a live database
+  # reachable over ODBC.
+  doCheck = false;
+
+  meta = {
+    description = "A Harlequin adapter for ODBC drivers";
+    homepage = "https://github.com/tconbeer/harlequin-odbc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      c4patino
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97713f685b95..d1433ad95217 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7545,6 +7545,8 @@ self: super: with self; {
 
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
+  harlequin-odbc = callPackage ../development/python-modules/harlequin-odbc { };
+
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
 
   hass-client = callPackage ../development/python-modules/hass-client { };
