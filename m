From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chipwhisperer: restrict updates to release versions
Date: Tue, 08 Dec 2026 22:34:04 +0000
Message-ID: <599605.patch.4fe21ef1e9cd@nixpkgs.nixlore.dev>
In-Reply-To: <599605@nixpkgs.nixlore.dev>
References: <599605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599605/commits/4fe21ef1e9cddc925c2fc916c9d81c4b5d202dbf
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chipwhisperer/default.nix       | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
index 8f467b1d0336..37d130308895 100644
--- a/pkgs/development/python-modules/chipwhisperer/default.nix
+++ b/pkgs/development/python-modules/chipwhisperer/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # build
   setuptools,
@@ -52,9 +53,7 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  nativeBuildInputs = [
-    cython
-  ];
+  nativeBuildInputs = [ cython ];
 
   dependencies = [
     colorama
@@ -70,9 +69,7 @@ buildPythonPackage rec {
     pycryptodome
   ];
 
-  nativeInstallCheckInputs = [
-    udevCheckHook
-  ];
+  nativeInstallCheckInputs = [ udevCheckHook ];
   postPatch = ''
     substituteInPlace software/chipwhisperer/__init__.py \
       --replace-fail "__version__ = '6.0.0'" "__version__ = '6.1.0'"
@@ -108,6 +105,11 @@ buildPythonPackage rec {
 
   disabledTests = [ "TestCPA" ]; # Tries to open a tutorial project
 
+  # The GitHub release feed also includes non-release tags
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   meta = {
     description = "Toolchain for side-channel power analysis and glitching attacks";
     homepage = "https://github.com/newaetech/chipwhisperer";
