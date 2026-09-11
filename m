From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-build-plantuml-plugin: fix build
Date: Fri, 11 Sep 2026 17:11:48 +0000
Message-ID: <562344.patch.c56d3046395a@nixpkgs.nixlore.dev>
In-Reply-To: <562344@nixpkgs.nixlore.dev>
References: <562344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562344/commits/c56d3046395a0a811d5c092afd23efbb99fdaeb9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-build-plantuml-plugin/default.nix  | 47 +++++++++++++++++++
 .../mkdocs-build-plantuml/default.nix         | 47 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 50 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
 delete mode 100644 pkgs/development/python-modules/mkdocs-build-plantuml/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix b/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
new file mode 100644
index 000000000000..0495c7c684ff
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pkgs, # Only for pkgs.plantuml,
+  setuptools,
+  httplib2,
+  mkdocs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-build-plantuml";
+  version = "2.1.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "christo-ph";
+    repo = "mkdocs_build_plantuml";
+    tag = finalAttrs.version;
+    hash = "sha256-KTtZXeMZwbrx1M6Keu9BzT3GmarsVx9kEmn63rwHatI=";
+  };
+
+  # There's only one substitution, no patch is needed.
+  postPatch = ''
+    substituteInPlace mkdocs_build_plantuml_plugin/plantuml.py \
+      --replace-fail "shutil.which('plantuml') or 'plantuml'" "'${lib.getExe pkgs.plantuml}'"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httplib2
+    mkdocs
+  ];
+
+  pythonImportsCheck = [ "mkdocs_build_plantuml_plugin" ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    description = "MkDocs plugin to help generate your plantuml images locally or remotely as files (NOT inline)";
+    homepage = "https://github.com/christo-ph/mkdocs_build_plantuml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix b/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix
deleted file mode 100644
index d8a10c559648..000000000000
--- a/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pkgs, # Only for pkgs.plantuml,
-  setuptools,
-  httplib2,
-  mkdocs,
-}:
-
-buildPythonPackage rec {
-  pname = "mkdocs-build-plantuml";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "christo-ph";
-    repo = "mkdocs_build_plantuml";
-    tag = version;
-    hash = "sha256-KTtZXeMZwbrx1M6Keu9BzT3GmarsVx9kEmn63rwHatI=";
-  };
-
-  # There's only one substitution, no patch is needed.
-  postPatch = ''
-    substituteInPlace mkdocs_build_plantuml_plugin/plantuml.py \
-      --replace-fail "shutil.which('plantuml') or 'plantuml'" "'${lib.getExe pkgs.plantuml}'"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    httplib2
-    mkdocs
-  ];
-
-  pythonImportsCheck = [ "mkdocs_build_plantuml_plugin" ];
-
-  # No tests available
-  doCheck = false;
-
-  meta = {
-    description = "MkDocs plugin to help generate your plantuml images locally or remotely as files (NOT inline)";
-    homepage = "https://github.com/christo-ph/mkdocs_build_plantuml";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 614ce7fd067f..442708a80e23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10932,7 +10932,9 @@ self: super: with self; {
 
   mkdocs-backlinks = callPackage ../development/python-modules/mkdocs-backlinks { };
 
-  mkdocs-build-plantuml = callPackage ../development/python-modules/mkdocs-build-plantuml { };
+  mkdocs-build-plantuml-plugin =
+    callPackage ../development/python-modules/mkdocs-build-plantuml-plugin
+      { };
 
   mkdocs-callouts = callPackage ../development/python-modules/mkdocs-callouts { };
 
