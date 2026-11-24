From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.datacache: init at 1.40.2
Date: Tue, 24 Nov 2026 09:51:50 +0000
Message-ID: <592509.patch.c6cfb092fb45@nixpkgs.nixlore.dev>
In-Reply-To: <592509@nixpkgs.nixlore.dev>
References: <592509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592509/commits/c6cfb092fb45b74650a1c59defbffad89af5f18f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/datacache/default.nix      | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/datacache/default.nix

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
new file mode 100644
index 000000000000..9488ddd81482
--- /dev/null
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  argcomplete,
+  filelock,
+  pandas,
+  platformdirs,
+  requests,
+  tqdm,
+
+  # optional-dependencies
+  lxml,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datacache";
+  version = "1.40.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openvax";
+    repo = "datacache";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1WR+Cy/h9O7jqaYxQ9szXfKxMEZtS6L/b0h+mePt62A=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    argcomplete
+    filelock
+    pandas
+    platformdirs
+    requests
+    tqdm
+  ];
+
+  optional-dependencies = {
+    html = [ lxml ];
+  };
+
+  pythonImportsCheck = [ "datacache" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  # Tests spin up a local HTTP server
+  __darwinAllowLocalNetworking = true;
+
+  disabledTests = [
+    # AttributeError: module 'os' has no attribute 'getuid'
+    # (the test removes `os.getuid` and `getpass` falls back on it, as `$USER` is unset in the sandbox)
+    "test_users_are_told_apart_without_numeric_ids"
+  ];
+
+  meta = {
+    description = "Helpers for transparently downloading datasets";
+    homepage = "https://github.com/openvax/datacache";
+    changelog = "https://github.com/openvax/datacache/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "datacache";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 942cb346511f..8473a350ea88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4168,6 +4168,8 @@ self: super: with self; {
 
   databricks-sql-connector = callPackage ../development/python-modules/databricks-sql-connector { };
 
+  datacache = callPackage ../development/python-modules/datacache { };
+
   dataclass-csv = callPackage ../development/python-modules/dataclass-csv { };
 
   dataclass-factory = callPackage ../development/python-modules/dataclass-factory { };
