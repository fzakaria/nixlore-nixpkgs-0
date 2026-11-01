From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-hcli: 0.21.0 -> 0.27.3
Date: Sun, 01 Nov 2026 11:18:33 +0000
Message-ID: <581712.patch.b532bc308c4d@nixpkgs.nixlore.dev>
In-Reply-To: <581712@nixpkgs.nixlore.dev>
References: <581712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581712/commits/b532bc308c4dc32549ac5862a788c3cfca87bac0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HexRaysSA/ida-hcli/compare/v0.21.0...v0.27.3

Changelog: https://github.com/HexRaysSA/ida-hcli/blob/refs/tags/v0.27.3/CHANGELOG.md
---
 .../python-modules/ida-hcli/default.nix       | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ida-hcli/default.nix b/pkgs/development/python-modules/ida-hcli/default.nix
index fde793025e70..b6a391f97943 100644
--- a/pkgs/development/python-modules/ida-hcli/default.nix
+++ b/pkgs/development/python-modules/ida-hcli/default.nix
@@ -22,23 +22,27 @@
   setuptools,
   tenacity,
   tomli,
+  truststore,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-hcli";
-  version = "0.21.0";
+  version = "0.27.3";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-hcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GCR+DcZ3RZevfS2OO44LpkiQ7Fk1WtZpivLh2VONbHg=";
+    hash = "sha256-6K7G8pOYPRpkdvSdoWbDl8TDJnWl3sPNdxmwhBcC+rc=";
   };
 
+  postPatch = ''
+    # mix_stderr was removed in Click 8.2
+    find tests -name "*.py" -exec sed -i 's/CliRunner(mix_stderr=False)/CliRunner()/g' {} +
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -55,6 +59,7 @@ buildPythonPackage (finalAttrs: {
     semantic-version
     tenacity
     tomli
+    truststore
   ];
 
   nativeCheckInputs = [
@@ -77,6 +82,21 @@ buildPythonPackage (finalAttrs: {
     "tests/lib/test_plugin_install.py"
     "tests/lib/test_plugin_records.py"
     "tests/lib/test_plugin_settings.py"
+    # Tests require network access (uv pip install / venv creation)
+    "tests/lib/test_plugin_dependency_migration.py"
+    "tests/lib/test_python_environment_commands.py"
+  ];
+
+  disabledTests = [
+    # Require network access for uv pip install
+    "test_airgapped_workflow_bundle_repo"
+    "test_install_from_extracted_bundle_directory"
+    "test_offline_install_from_named_bundle_repository"
+    # Require network access for pip wheel download
+    "test_download_cell_wheelhouse_includes_optional_dependency_with_wheels"
+    "test_download_cell_wheelhouse_skips_optional_dependency_without_wheels"
+    "test_download_cell_wheelhouse_fails_for_required_python_dependency_without_wheels"
+    "test_bundle_create_downloads_wheels_without_ida"
   ];
 
   passthru.updateScript = nix-update-script { };
