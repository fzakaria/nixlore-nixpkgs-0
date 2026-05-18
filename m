From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.dagster-postgres: init at 0.29.5
Date: Mon, 18 May 2026 14:45:59 +0000
Message-ID: <521607.patch.09da8575f2f4@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/09da8575f2f4bdca4f730f2c5f1ab94d712e90d9
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL storage backend for Dagster.
---
 .../dagster-postgres/default.nix              | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-postgres/default.nix

diff --git a/pkgs/development/python-modules/dagster-postgres/default.nix b/pkgs/development/python-modules/dagster-postgres/default.nix
new file mode 100644
index 000000000000..0e508a7ab8b3
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-postgres/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  hatchling,
+
+  dagster,
+  psycopg2,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-postgres";
+  # Tracks the Dagster libraries 0.X versioning (offset from core: 1.13.5 -> 0.29.5).
+  version = "0.29.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dagster-io";
+    repo = "dagster";
+    tag = "1.13.5";
+    hash = "sha256-I/yve9ztaaV9AXnWkocFplgrhxCm6KI7bd/W9TawQOM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-postgres";
+
+  build-system = [ hatchling ];
+
+  # Upstream pins `psycopg2-binary`; nixpkgs builds `psycopg2` from source which
+  # exposes the same `psycopg2` Python import, so drop the pip-name constraint
+  # from the wheel's metadata and depend on `psycopg2` instead.
+  pythonRemoveDeps = [ "psycopg2-binary" ];
+
+  dependencies = [
+    dagster
+    psycopg2
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_postgres" ];
+
+  # nix-update-script is omitted: this package uses Dagster's offset library
+  # versioning (0.X.Y here vs the monorepo's 1.A.B tag), so both `version` and
+  # `src.tag` must move together on each bump. Update manually.
+
+  meta = {
+    description = "PostgreSQL storage backend for Dagster";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abbd89e51bf7..dd63b200993f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3561,6 +3561,8 @@ self: super: with self; {
 
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
+  dagster-postgres = callPackage ../development/python-modules/dagster-postgres { };
+
   dagster-rest-resources = callPackage ../development/python-modules/dagster-rest-resources { };
 
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
