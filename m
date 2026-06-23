From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.adbc-driver-postgresql: init at 1.11.0
Date: Tue, 23 Jun 2026 16:04:59 +0000
Message-ID: <534632.patch.5bdd4b74fb1b@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/5bdd4b74fb1b8b4533ec194ca16d457652b26701
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adbc-driver-postgresql/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbc-driver-postgresql/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-postgresql/default.nix b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
new file mode 100644
index 000000000000..0087c0eb385f
--- /dev/null
+++ b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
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
+  pname = "adbc-driver-postgresql";
+  version = "1.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "adbc_driver_postgresql";
+    inherit (finalAttrs) version;
+    hash = "sha256-9WiLhkiseobYuJNAIxuzaGrF31buldHKC4ddrV1StIo=";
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
+  # Tests require several unknown pytest fixture `postgres_uri`
+  doCheck = false;
+
+  env.ADBC_POSTGRESQL_LIBRARY = "libadbc_driver_postgresql${stdenv.hostPlatform.extensions.sharedLibrary}";
+  preBuild = ''
+    cp ${lib.getLib arrow-adbc}/lib/$ADBC_POSTGRESQL_LIBRARY .
+    chmod u+w $ADBC_POSTGRESQL_LIBRARY
+  '';
+
+  pythonImportsCheck = [
+    "adbc_driver_postgresql"
+  ];
+
+  meta = {
+    description = "libpq-based ADBC driver for working with PostgreSQL";
+    homepage = "https://pypi.org/project/adbc-driver-postgresql";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a57a524745b2..6535b9ee5f74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -89,6 +89,8 @@ self: super: with self; {
 
   adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
 
+  adbc-driver-postgresql = callPackage ../development/python-modules/adbc-driver-postgresql { };
+
   adbc-driver-snowflake = callPackage ../development/python-modules/adbc-driver-snowflake { };
 
   adbc-driver-sqlite = callPackage ../development/python-modules/adbc-driver-sqlite { };
