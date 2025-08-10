From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.pytest-shutil: update dependencies
Date: Sun, 10 Aug 2025 10:36:31 +0000
Message-ID: <432489.patch.1b605d262685@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/1b605d262685f86659acbb57fe64dfd34c5fb7b0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-shutil/default.nix          | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-shutil/default.nix b/pkgs/development/python-modules/pytest-shutil/default.nix
index 36b88d7ffea3..8636389eb12b 100644
--- a/pkgs/development/python-modules/pytest-shutil/default.nix
+++ b/pkgs/development/python-modules/pytest-shutil/default.nix
@@ -6,12 +6,9 @@
 
   # build-time
   setuptools,
-  setuptools-git,
 
   # runtime
   pytest,
-  mock,
-  path,
   execnet,
   termcolor,
   six,
@@ -31,14 +28,11 @@ buildPythonPackage {
 
   build-system = [
     setuptools
-    setuptools-git
   ];
 
   buildInputs = [ pytest ];
 
   dependencies = [
-    mock
-    path
     execnet
     termcolor
     six
@@ -46,10 +40,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    "test_pretty_formatter"
-  ]
-  ++ lib.optionals isPyPy [
+  disabledTests = lib.optionals isPyPy [
     "test_run"
     "test_run_integration"
   ];
