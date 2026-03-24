From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pytest-flake8-path: init at 1.7.0
Date: Tue, 24 Mar 2026 17:05:53 +0000
Message-ID: <503101.patch.9fe82562ce29@nixpkgs.nixlore.dev>
In-Reply-To: <503101@nixpkgs.nixlore.dev>
References: <503101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503101/commits/9fe82562ce29494e4720d19acabc686633d95d53
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-flake8-path/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-flake8-path/default.nix

diff --git a/pkgs/development/python-modules/pytest-flake8-path/default.nix b/pkgs/development/python-modules/pytest-flake8-path/default.nix
new file mode 100644
index 000000000000..30427421340d
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-flake8-path/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  flake8,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-flake8-path";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "pytest-flake8-path";
+    tag = finalAttrs.version;
+    hash = "sha256-YdXrFz4yOL37e7wtfxcjNfeL54WQTa4a61qF2kuoNBU=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ flake8 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "pytest_flake8_path" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "pytest fixture for testing flake8 plugins";
+    homepage = "https://github.com/adamchainz/pytest-flake8-path";
+    changelog = "https://github.com/adamchainz/pytest-flake8-path/blob/main/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ winter ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cccaf06848c..45d5f22c0d06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15266,6 +15266,8 @@ self: super: with self; {
 
   pytest-flake8 = callPackage ../development/python-modules/pytest-flake8 { };
 
+  pytest-flake8-path = callPackage ../development/python-modules/pytest-flake8-path { };
+
   pytest-flakes = callPackage ../development/python-modules/pytest-flakes { };
 
   pytest-flask = callPackage ../development/python-modules/pytest-flask { };
