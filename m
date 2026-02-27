From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlacodegen: init at 5.0.0
Date: Fri, 27 Feb 2026 22:11:20 +0000
Message-ID: <494996.patch.2b1001a985f8@nixpkgs.nixlore.dev>
In-Reply-To: <494996@nixpkgs.nixlore.dev>
References: <494996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494996/commits/2b1001a985f8c3899ba76641da7175f46e82a683
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlacodegen/default.nix    | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlacodegen/default.nix

diff --git a/pkgs/development/python-modules/sqlacodegen/default.nix b/pkgs/development/python-modules/sqlacodegen/default.nix
new file mode 100644
index 000000000000..806160da9127
--- /dev/null
+++ b/pkgs/development/python-modules/sqlacodegen/default.nix
@@ -0,0 +1,67 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  geoalchemy2,
+  inflect,
+  lib,
+  mysql-connector-python,
+  nix-update-script,
+  pgvector,
+  psycopg,
+  pytestCheckHook,
+  setuptools-scm,
+  sqlalchemy-citext,
+  sqlalchemy,
+  sqlmodel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sqlacodegen";
+  version = "5.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "agronholm";
+    repo = "sqlacodegen";
+    tag = finalAttrs.version;
+    hash = "sha256-U3nrRxqcTaqU9dL6Dpb8gIlvlGfITvB4O6ApgoiHxqg=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    inflect
+    sqlalchemy
+  ];
+
+  nativeBuildInputs = [
+    geoalchemy2
+    pgvector
+    sqlalchemy-citext
+    sqlmodel
+  ];
+
+  nativeCheckInputs = [
+    mysql-connector-python
+    psycopg
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "sqlacodegen" ];
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Reads the structure of an existing database and generates the appropriate SQLAlchemy model code";
+    homepage = "https://github.com/agronholm/sqlacodegen";
+    changelog = "https://github.com/agronholm/sqlacodegen/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gaelj ];
+    mainProgram = "sqlacodegen";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fb6b2a79283..fd30862b0cca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20239,6 +20239,8 @@ self: super: with self; {
 
   sqids = callPackage ../development/python-modules/sqids { };
 
+  sqlacodegen = callPackage ../development/python-modules/sqlacodegen { };
+
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
   sqlalchemy-adapter = callPackage ../development/python-modules/sqlalchemy-adapter { };
