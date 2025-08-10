From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.setuptools-git: hardcode path to git executable
Date: Sun, 10 Aug 2025 10:36:33 +0000
Message-ID: <432489.patch.6f79057e3acd@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/6f79057e3acdb79e0cb76322a80a4e1c6572f0be
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-git/default.nix | 31 +++++++++++++------
 .../setuptools-git/hardcode-git-path.patch    | 31 +++++++++++++++++++
 2 files changed, 52 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/setuptools-git/hardcode-git-path.patch

diff --git a/pkgs/development/python-modules/setuptools-git/default.nix b/pkgs/development/python-modules/setuptools-git/default.nix
index ae5b4224ad0f..4431e1d8c751 100644
--- a/pkgs/development/python-modules/setuptools-git/default.nix
+++ b/pkgs/development/python-modules/setuptools-git/default.nix
@@ -1,26 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pkgs,
+  fetchFromGitHub,
+  gitMinimal,
+  replaceVars,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "setuptools-git";
   version = "1.2";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ff64136da01aabba76ae88b050e7197918d8b2139ccbf6144e14d472b9c40445";
+  src = fetchFromGitHub {
+    owner = "msabramo";
+    repo = "setuptools-git";
+    tag = version;
+    hash = "sha256-dbQ15y62nanuWgh2puLYSio391Ja3SF+HrafvTBVNbk=";
   };
 
-  propagatedBuildInputs = [ pkgs.git ];
+  patches = [
+    (replaceVars ./hardcode-git-path.patch {
+      git = lib.getExe gitMinimal;
+    })
+  ];
+
+  build-system = [ setuptools ];
+
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Setuptools revision control system plugin for Git";
-    homepage = "https://pypi.python.org/pypi/setuptools-git";
-    license = licenses.bsd3;
+    homepage = "https://github.com/msabramo/setuptools-git";
+    license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/setuptools-git/hardcode-git-path.patch b/pkgs/development/python-modules/setuptools-git/hardcode-git-path.patch
new file mode 100644
index 000000000000..1cd8599c51b1
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-git/hardcode-git-path.patch
@@ -0,0 +1,31 @@
+diff --git a/setuptools_git/__init__.py b/setuptools_git/__init__.py
+index 24c9b8c..a289aca 100644
+--- a/setuptools_git/__init__.py
++++ b/setuptools_git/__init__.py
+@@ -28,7 +28,7 @@ def version_calc(dist, attr, value):
+ 
+ 
+ def calculate_version():
+-    return check_output(['git', 'describe', '--tags', '--dirty']).strip()
++    return check_output(['@git@', 'describe', '--tags', '--dirty']).strip()
+ 
+ 
+ def ntfsdecode(path):
+@@ -64,7 +64,7 @@ def gitlsfiles(dirname=''):
+ 
+     try:
+         topdir = check_output(
+-            ['git', 'rev-parse', '--show-toplevel'], cwd=dirname or None,
++            ['@git@', 'rev-parse', '--show-toplevel'], cwd=dirname or None,
+             stderr=PIPE).strip()
+ 
+         if sys.platform == 'win32':
+@@ -73,7 +73,7 @@ def gitlsfiles(dirname=''):
+             cwd = topdir
+ 
+         filenames = check_output(
+-            ['git', 'ls-files', '-z'], cwd=cwd, stderr=PIPE)
++            ['@git@', 'ls-files', '-z'], cwd=cwd, stderr=PIPE)
+     except (CalledProcessError, OSError):
+         # Setuptools mandates we fail silently
+         return res
