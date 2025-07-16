From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy-adapter: init at 1.3.0
Date: Wed, 16 Jul 2025 15:09:21 +0000
Message-ID: <425813.patch.cf18bddd6f16@nixpkgs.nixlore.dev>
In-Reply-To: <425813@nixpkgs.nixlore.dev>
References: <425813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425813/commits/cf18bddd6f16aa9ec010ad7050dee62f996e5864
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://claude.ai/code/session_01Ee8e4Awf7cQu1tENN1FoAs
---
 .../sqlalchemy-adapter/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-adapter/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
new file mode 100644
index 000000000000..9b42b21d80c0
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pycasbin,
+  sqlalchemy,
+}:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy-adapter";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "officialpycasbin";
+    repo = "sqlalchemy-adapter";
+    tag = "v${version}";
+    hash = "sha256-/t+4YFfrV20zy6enaL1rBrj2G06z2y71ogaN8MeLFcQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pycasbin
+    sqlalchemy
+  ];
+
+  checkPhase = ''
+    python3 tests/test_adapter.py
+  '';
+
+  pythonImportsCheck = [ "sqlalchemy_adapter" ];
+
+  meta = {
+    description = "SQLAlchemy Adapter for PyCasbin";
+    homepage = "https://github.com/officialpycasbin/sqlalchemy-adapter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ carlthome ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70be9bcde846..cf2d34a96755 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17002,6 +17002,8 @@ self: super: with self; {
 
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
+  sqlalchemy-adapter = callPackage ../development/python-modules/sqlalchemy-adapter { };
+
   sqlalchemy-citext = callPackage ../development/python-modules/sqlalchemy-citext { };
 
   sqlalchemy-cockroachdb = callPackage ../development/python-modules/sqlalchemy-cockroachdb { };
