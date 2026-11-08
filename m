From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dbt-tests-adapter: init at 1.20.0
Date: Sun, 08 Nov 2026 22:10:14 +0000
Message-ID: <585143.patch.36128cc5f94f@nixpkgs.nixlore.dev>
In-Reply-To: <585143@nixpkgs.nixlore.dev>
References: <585143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585143/commits/36128cc5f94fd7606e423b26aca6c77b17375777
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbt-tests-adapter/default.nix             | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbt-tests-adapter/default.nix

diff --git a/pkgs/development/python-modules/dbt-tests-adapter/default.nix b/pkgs/development/python-modules/dbt-tests-adapter/default.nix
new file mode 100644
index 000000000000..21d15955edb2
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-tests-adapter/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  agate,
+  buildPythonPackage,
+  fetchFromGitHub,
+  dbt-adapters,
+  dbt-common,
+  hatchling,
+  pyyaml,
+  freezegun,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
+  pytest-dotenv,
+  pytest-mock,
+  pytest-xdist,
+  postgresql,
+  postgresqlTestHook,
+  git,
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-tests-adapter";
+  version = "1.20.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dbt-labs";
+    repo = "dbt-adapters";
+    # Check https://pypi.org/project/dbt-tests-adapter/#history for version to revision mapping
+    rev = "ccfd06c70900545577795f7730596a7d274b1edc";
+    hash = "sha256-Kf+rQgxhdSe0QYcjk3kS+SzNBdTtTWWtCzAVUGU7/pE=";
+  };
+
+  sourceRoot = "${src.name}/dbt-tests-adapter";
+
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  dependencies = [
+    dbt-adapters
+    dbt-common
+    pyyaml
+    freezegun
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "dbt.tests.adapter" ];
+
+  meta = {
+    description = "Internal test utilities for dbt adapters";
+    homepage = "https://github.com/dbt-labs/dbt-adapters/tree/main/dbt-tests-adapter";
+    changelog = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-tests-adapter/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.fliegendewurst ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 616db1389297..b4341a4fe9b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4230,6 +4230,8 @@ self: super: with self; {
 
   dbt-snowflake = callPackage ../development/python-modules/dbt-snowflake { };
 
+  dbt-tests-adapter = callPackage ../development/python-modules/dbt-tests-adapter { };
+
   dbus-client-gen = callPackage ../development/python-modules/dbus-client-gen { };
 
   dbus-deviation = callPackage ../development/python-modules/dbus-deviation { };
