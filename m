From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3packages.sqlalchemy-adapter: init at 1.9.0
Date: Sun, 19 Apr 2026 22:26:49 +0000
Message-ID: <511582.patch.2e8a5f682f1a@nixpkgs.nixlore.dev>
In-Reply-To: <511582@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582/commits/2e8a5f682f1a28b353c0996869b5932a693783b7
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-adapter/default.nix            | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-adapter/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
new file mode 100644
index 000000000000..0a2cbe6f46ff
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  pycasbin,
+  sqlalchemy,
+  setuptools,
+
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "sqlalchemy-adapter";
+  version = "1.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "officialpycasbin";
+    repo = "sqlalchemy-adapter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FjxRSJ+3IIdtKkpZvkL/KzH7gn4IJjCTchABglfcyQ4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycasbin
+    sqlalchemy
+  ];
+
+  pythonImportsCheck = [
+    "sqlalchemy_adapter"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "SQLAlchemy Adapter for PyCasbin";
+    homepage = "https://github.com/officialpycasbin/sqlalchemy-adapter";
+    changelog = "https://github.com/apache/casbin-python-sqlalchemy-adapter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..fa9bb11f7be5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18422,6 +18422,8 @@ self: super: with self; {
 
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
+  sqlalchemy-adapter = callPackage ../development/python-modules/sqlalchemy-adapter { };
+
   sqlalchemy-citext = callPackage ../development/python-modules/sqlalchemy-citext { };
 
   sqlalchemy-cockroachdb = callPackage ../development/python-modules/sqlalchemy-cockroachdb { };
