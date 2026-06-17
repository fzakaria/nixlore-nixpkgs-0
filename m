From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.luigi: move from top-level
Date: Wed, 17 Jun 2026 18:14:49 +0000
Message-ID: <532742.patch.c349981774ef@nixpkgs.nixlore.dev>
In-Reply-To: <532742@nixpkgs.nixlore.dev>
References: <532742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532742/commits/c349981774ef06cc814a96ac9abe8d0043719d07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luigi/package.nix             | 48 +--------------
 .../python-modules/luigi/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 61 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/python-modules/luigi/default.nix

diff --git a/pkgs/by-name/lu/luigi/package.nix b/pkgs/by-name/lu/luigi/package.nix
index ff1ba281badb..1ba48b5bb157 100644
--- a/pkgs/by-name/lu/luigi/package.nix
+++ b/pkgs/by-name/lu/luigi/package.nix
@@ -1,51 +1,5 @@
 {
-  lib,
   python3Packages,
-  fetchPypi,
 }:
 
-python3Packages.python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "luigi";
-  version = "3.8.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "luigi";
-    inherit (finalAttrs) version;
-    hash = "sha256-L6XrXTR05JXeCb2WT1ApNsCPix624PPKPIppEWw40MM=";
-  };
-
-  build-system = with python3Packages; [
-    hatchling
-    hatch-fancy-pypi-readme
-  ];
-
-  pythonRelaxDeps = [ "tenacity" ];
-
-  dependencies = with python3Packages; [
-    python-dateutil
-    tornado
-    python-daemon
-    tenacity
-    typing-extensions
-  ];
-
-  pythonImportsCheck = [ "luigi" ];
-
-  # Requires tox, hadoop, and google cloud
-  doCheck = false;
-
-  # This enables accessing modules stored in cwd
-  makeWrapperArgs = [ "--prefix PYTHONPATH . :" ];
-
-  meta = {
-    description = "Python package that helps you build complex pipelines of batch jobs";
-    longDescription = ''
-      Luigi handles dependency resolution, workflow management, visualization,
-      handling failures, command line integration, and much more.
-    '';
-    homepage = "https://github.com/spotify/luigi";
-    changelog = "https://github.com/spotify/luigi/releases/tag/${finalAttrs.version}";
-    license = [ lib.licenses.asl20 ];
-  };
-})
+python3Packages.toPythonApplication python3Packages.luigi
diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
new file mode 100644
index 000000000000..eee8fc8b6f73
--- /dev/null
+++ b/pkgs/development/python-modules/luigi/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-fancy-pypi-readme,
+  hatchling,
+  python-daemon,
+  python-dateutil,
+  tenacity,
+  tornado,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "luigi";
+  version = "3.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "luigi";
+    inherit (finalAttrs) version;
+    hash = "sha256-L6XrXTR05JXeCb2WT1ApNsCPix624PPKPIppEWw40MM=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
+
+  pythonRelaxDeps = [ "tenacity" ];
+
+  dependencies = [
+    python-dateutil
+    tornado
+    python-daemon
+    tenacity
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "luigi" ];
+
+  # Requires tox, hadoop, and google cloud
+  doCheck = false;
+
+  # This enables accessing modules stored in cwd
+  makeWrapperArgs = [ "--prefix PYTHONPATH . :" ];
+
+  meta = {
+    description = "Python package that helps you build complex pipelines of batch jobs";
+    longDescription = ''
+      Luigi handles dependency resolution, workflow management, visualization,
+      handling failures, command line integration, and much more.
+    '';
+    homepage = "https://github.com/spotify/luigi";
+    changelog = "https://github.com/spotify/luigi/releases/tag/${finalAttrs.version}";
+    license = [ lib.licenses.asl20 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e7fc45de4ae..b46df1489f11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9530,6 +9530,8 @@ self: super: with self; {
 
   luhn = callPackage ../development/python-modules/luhn { };
 
+  luigi = callPackage ../development/python-modules/luigi { };
+
   luma-core = callPackage ../development/python-modules/luma-core { };
 
   luna-soc = callPackage ../development/python-modules/luna-soc { };
