From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.astroquery: fix build
Date: Fri, 14 Aug 2026 10:12:36 +0000
Message-ID: <552608.patch.36cd50a2138c@nixpkgs.nixlore.dev>
In-Reply-To: <552608@nixpkgs.nixlore.dev>
References: <552608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552608/commits/36cd50a2138cecb99a324fac7e99930c975c7023
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astroquery/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 5c932951dc8e..0b80ff8f76f4 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -19,7 +19,7 @@
   pytestCheckHook,
   pyvo,
   astropy-helpers,
-  setuptools,
+  setuptools_80,
   writableTmpDirAsHomeHook,
 }:
 
@@ -42,12 +42,14 @@ buildPythonPackage rec {
     filterwarnings_new=$(printf 'filterwarnings =\n    error\n    ignore:astropy.samp.*deprecated:Warning')
     substituteInPlace setup.cfg \
       --replace-fail "$filterwarnings_old" "$filterwarnings_new"
+    # Disable automatic update of the astropy-helper module
+    substituteInPlace setup.cfg --replace-fail "auto_use = True" "auto_use = False"
   '';
 
   build-system = [
-    astropy-helpers
+    (astropy-helpers.override { setuptools = setuptools_80; })
     pkg-resources-backport
-    setuptools
+    setuptools_80
   ];
 
   dependencies = [
@@ -59,7 +61,9 @@ buildPythonPackage rec {
     pyvo
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
     boto3
     matplotlib
     pillow
