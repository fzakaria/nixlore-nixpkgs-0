From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vermin: move from top-level
Date: Tue, 10 Nov 2026 21:16:48 +0000
Message-ID: <586410.patch.2fd3b48f78c6@nixpkgs.nixlore.dev>
In-Reply-To: <586410@nixpkgs.nixlore.dev>
References: <586410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586410/commits/2fd3b48f78c6c22c71ca1b854038570553a4d0c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has an experimental Python API.
---
 pkgs/by-name/ve/vermin/package.nix            | 38 +------------------
 .../python-modules/vermin/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 41 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/python-modules/vermin/default.nix

diff --git a/pkgs/by-name/ve/vermin/package.nix b/pkgs/by-name/ve/vermin/package.nix
index 22ff76e08688..24d8a2e1a7c8 100644
--- a/pkgs/by-name/ve/vermin/package.nix
+++ b/pkgs/by-name/ve/vermin/package.nix
@@ -1,40 +1,6 @@
 {
-  lib,
-  fetchFromGitHub,
   python3Packages,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "vermin";
-  version = "1.9.2";
-  pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "netromdk";
-    repo = "vermin";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XOruR+/9Ujoz6Pa7v6ux6aw4+mkNhlY+sldSttxhjeo=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    setuptools
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    python runtests.py
-    runHook postCheck
-  '';
-
-  meta = {
-    mainProgram = "vermin";
-    homepage = "https://github.com/netromdk/vermin";
-    changelog = "https://github.com/netromdk/vermin/releases/tag/v${finalAttrs.version}";
-    description = "Concurrently detect the minimum Python versions needed to run code";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.fidgetingbits ];
-  };
-})
+with python3Packages;
+toPythonApplication vermin
diff --git a/pkgs/development/python-modules/vermin/default.nix b/pkgs/development/python-modules/vermin/default.nix
new file mode 100644
index 000000000000..2645f9cf7009
--- /dev/null
+++ b/pkgs/development/python-modules/vermin/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vermin";
+  version = "1.9.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netromdk";
+    repo = "vermin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XOruR+/9Ujoz6Pa7v6ux6aw4+mkNhlY+sldSttxhjeo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python runtests.py
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://github.com/netromdk/vermin/releases/tag/${finalAttrs.src.tag}";
+    description = "Concurrently detect the minimum Python versions needed to run code";
+    homepage = "https://github.com/netromdk/vermin";
+    license = lib.licenses.mit;
+    mainProgram = "vermin";
+    maintainers = [ lib.maintainers.fidgetingbits ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63265fbbf8b1..badf28002604 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22436,7 +22436,7 @@ self: super: with self; {
 
   verlib2 = callPackage ../development/python-modules/verlib2 { };
 
-  vermin = toPythonModule (pkgs.vermin.override { python3Packages = self; });
+  vermin = callPackage ../development/python-modules/vermin { };
 
   versioneer = callPackage ../development/python-modules/versioneer { };
 
