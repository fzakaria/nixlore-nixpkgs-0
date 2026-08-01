From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pysigma-backend-crowdstrike: rename
Date: Sat, 01 Aug 2026 17:15:56 +0000
Message-ID: <548137.patch.468521aab11c@nixpkgs.nixlore.dev>
In-Reply-To: <548137@nixpkgs.nixlore.dev>
References: <548137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548137/commits/468521aab11c7f5edb8ed462c3d5bfa024cb46bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysigma-backend-crowdstrike/default.nix   | 42 ++++++++++++++++++
 .../pysigma-pipeline-crowdstrike/default.nix  | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  8 ++--
 4 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
 delete mode 100644 pkgs/development/python-modules/pysigma-pipeline-crowdstrike/default.nix

diff --git a/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
new file mode 100644
index 000000000000..d341c38c8fe9
--- /dev/null
+++ b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pysigma,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysigma-backend-crowdstrike";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SigmaHQ";
+    repo = "pySigma-backend-crowdstrike";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c7+4/55rrVVVdw2Yy8emoiWkyKlCgP4PKdAa1XW+aYM=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pysigma ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sigma.pipelines.crowdstrike" ];
+
+  disabledTests = [
+    # Windows binary not mocked
+    "test_crowdstrike_pipeline_parentimage"
+  ];
+
+  meta = {
+    description = "Library to support CrowdStrike pipeline for pySigma";
+    homepage = "https://github.com/SigmaHQ/pySigma-backend-crowdstrike";
+    changelog = "https://github.com/SigmaHQ/pySigma-backend-crowdstrike/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/development/python-modules/pysigma-pipeline-crowdstrike/default.nix b/pkgs/development/python-modules/pysigma-pipeline-crowdstrike/default.nix
deleted file mode 100644
index 8376f21e26a7..000000000000
--- a/pkgs/development/python-modules/pysigma-pipeline-crowdstrike/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pysigma,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pysigma-pipeline-crowdstrike";
-  version = "3.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "SigmaHQ";
-    repo = "pySigma-pipeline-crowdstrike";
-    tag = "v${version}";
-    hash = "sha256-c7+4/55rrVVVdw2Yy8emoiWkyKlCgP4PKdAa1XW+aYM=";
-  };
-
-  pythonRelaxDeps = [ "pysigma" ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [ pysigma ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "sigma.pipelines.crowdstrike" ];
-
-  disabledTests = [
-    # Windows binary not mocked
-    "test_crowdstrike_pipeline_parentimage"
-  ];
-
-  meta = {
-    description = "Library to support CrowdStrike pipeline for pySigma";
-    homepage = "https://github.com/SigmaHQ/pySigma-pipeline-crowdstrike";
-    changelog = "https://github.com/SigmaHQ/pySigma-pipeline-crowdstrike/releases/tag/${src.tag}";
-    license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fbf3dfc311c3..a7f2aeb80403 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -555,6 +555,7 @@ mapAliases {
   PyRSS2Gen = throw "'PyRSS2Gen' has been renamed to/replaced by 'pyrss2gen'"; # Converted to throw 2025-10-29
   pyside6-fluent-widgets = throw "pyside6-fluent-widgets has been removed, since it is unmaintained"; # added 2025-08-20
   pysidesix-frameless-window = throw "pysidesix-frameless-window has been removed, since it is unmaintained"; # added 2025-08-20
+  pysigma-pipeline-crowdstrike = pysigma-backend-crowdstrike; # added 2026-08-17
   pysmart-smartx = throw "'pysmart-smartx' has been renamed to/replaced by 'pysmart'"; # Converted to throw 2025-10-29
   pysmartapp = throw "'pysmartapp' has been removed since it is deprecated and archived upstream."; # Added 2026-06-03
   pySmartDL = throw "'pySmartDL' has been renamed to/replaced by 'pysmartdl'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ae5937d2aa7..e092979777f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16102,6 +16102,10 @@ self: super: with self; {
 
   pysigma = callPackage ../development/python-modules/pysigma { };
 
+  pysigma-backend-crowdstrike =
+    callPackage ../development/python-modules/pysigma-backend-crowdstrike
+      { };
+
   pysigma-backend-elasticsearch =
     callPackage ../development/python-modules/pysigma-backend-elasticsearch
       { };
@@ -16122,10 +16126,6 @@ self: super: with self; {
 
   pysigma-backend-sqlite = callPackage ../development/python-modules/pysigma-backend-sqlite { };
 
-  pysigma-pipeline-crowdstrike =
-    callPackage ../development/python-modules/pysigma-pipeline-crowdstrike
-      { };
-
   pysigma-pipeline-sysmon = callPackage ../development/python-modules/pysigma-pipeline-sysmon { };
 
   pysigma-pipeline-windows = callPackage ../development/python-modules/pysigma-pipeline-windows { };
