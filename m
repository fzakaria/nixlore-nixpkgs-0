From: "VtheRtech" <michaelvcumbo21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbt-duckdb: init at 1.9.6
Date: Fri, 31 Oct 2025 04:30:55 +0000
Message-ID: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
In-Reply-To: <457151@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151/commits/58e658451af4860318d79f6aebff3a9accf1a40d
X-GitHub-Login: oTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 12 +++----
 pkgs/by-name/db/dbt-duckdb/package.nix | 44 ++++++++++++++++++++++++++
 2 files changed, 50 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/db/dbt-duckdb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a19c795f07b3..df7baa62cfde 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19574,18 +19574,18 @@
     githubId = 25278;
     name = "Otavio Salvador";
   };
+  otheanalyst = {
+    name = "oTheAnalyst";
+    email = "unfixable47@proton.me";
+    github = "oTheAnalyst";
+    githubId = 30744769;
+  };
   otini = {
     name = "Olivier Nicole";
     email = "olivier@chnik.fr";
     github = "OlivierNicole";
     githubId = 14031333;
   };
-  otheanalyst ={
-    name = "oTheAnalyst";
-    email ="unfixable47@proton.me";
-    github ="otheanalyst";
-    githubId = "30744769";
-  };
   ottoblep = {
     name = "Severin Lochschmidt";
     email = "seviron53@gmail.com";
diff --git a/pkgs/by-name/db/dbt-duckdb/package.nix b/pkgs/by-name/db/dbt-duckdb/package.nix
new file mode 100644
index 000000000000..3450333c65ac
--- /dev/null
+++ b/pkgs/by-name/db/dbt-duckdb/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "dbt-duckdb";
+  version = "1.9.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "duckdb";
+    repo = "dbt-duckdb";
+    tag = version;
+    hash = "sha256-zuSOM5Vfr89aVGDcVQtK1Y4c3hRcL8pRscnvpeP6jbU=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.pbr
+  ];
+
+  pythonImportsCheck = [
+    "dbt.adapters.duckdb"
+  ];
+
+  dependencies = with python3Packages; [
+    dbt-common
+    dbt-adapters
+    duckdb
+    dbt-core
+  ];
+
+  env.PBR_VERSION = version;
+
+  meta = {
+    description = "Dbt (http://getdbt.com) adapter for DuckDB (http://duckdb.org)";
+    homepage = "https://github.com/duckdb/dbt-duckdb";
+    changelog = "https://github.com/duckdb/dbt-duckdb/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otheanalyst ];
+    mainProgram = "dbt-duckdb";
+  };
+}
