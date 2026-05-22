From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harfile: init at 0.4.0
Date: Fri, 22 May 2026 08:36:44 +0000
Message-ID: <522950.patch.832d7e9611f3@nixpkgs.nixlore.dev>
In-Reply-To: <522950@nixpkgs.nixlore.dev>
References: <522950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522950/commits/832d7e9611f336051d4da8261a64a8a949f64d80
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/harfile/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/harfile/default.nix

diff --git a/pkgs/development/python-modules/harfile/default.nix b/pkgs/development/python-modules/harfile/default.nix
new file mode 100644
index 000000000000..a33a0c56fad2
--- /dev/null
+++ b/pkgs/development/python-modules/harfile/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # tests
+  hypothesis,
+  jsonschema,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "harfile";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-NOLZ7zQQHXaVZr/6s8Qg4Ud3YXQwi+0aA27Y22AMq94=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    hypothesis
+    jsonschema
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "harfile" ];
+
+  meta = {
+    description = "Writer for HTTP Archive (HAR) files";
+    homepage = "https://github.com/schemathesis/harfile";
+    changelog = "https://github.com/schemathesis/harfile/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tembleking ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ace6ceb4be9..0656d42e2165 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7429,6 +7429,8 @@ self: super: with self; {
 
   hap-python = callPackage ../development/python-modules/hap-python { };
 
+  harfile = callPackage ../development/python-modules/harfile { };
+
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
