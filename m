From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-sqlalchemy: init at 0.3.2
Date: Fri, 17 Jul 2026 17:30:47 +0000
Message-ID: <542999.patch.860e08306637@nixpkgs.nixlore.dev>
In-Reply-To: <542999@nixpkgs.nixlore.dev>
References: <542999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542999/commits/860e08306637f829ef3713defd39d395f3b9ed39
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clickhouse-sqlalchemy/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix

diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
new file mode 100644
index 000000000000..0d3fc9604064
--- /dev/null
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  sqlalchemy,
+  requests,
+  clickhouse-driver,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "clickhouse-sqlalchemy";
+  version = "0.3.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Jn86mh0NGG65mkGJWmhJItMRJc6iFwLNfcc68czdEOc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # asynch is not packaged in nixpkgs; drop it from install_requires
+  # and disable the corresponding sqlalchemy dialect entry point.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'asynch>=0.2.2'," "" \
+      --replace-fail "('.asynch', 'asynch.base:ClickHouseDialect_asynch')," ""
+  '';
+
+  dependencies = [
+    sqlalchemy
+    requests
+    clickhouse-driver
+  ];
+
+  pythonImportsCheck = [
+    "clickhouse_sqlalchemy"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple ClickHouse SQLAlchemy Dialect";
+    homepage = "https://pypi.org/project/clickhouse-sqlalchemy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81b1bd4dac5a..e0b51166a6dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2957,6 +2957,8 @@ self: super: with self; {
 
   clickhouse-driver = callPackage ../development/python-modules/clickhouse-driver { };
 
+  clickhouse-sqlalchemy = callPackage ../development/python-modules/clickhouse-sqlalchemy { };
+
   cliff = callPackage ../development/python-modules/cliff { };
 
   clifford = callPackage ../development/python-modules/clifford { };
