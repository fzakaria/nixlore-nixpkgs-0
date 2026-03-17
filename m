From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.robotframework-databaselibrary: update dependencies
Date: Tue, 17 Mar 2026 04:29:28 +0000
Message-ID: <500627.patch.7bc57a43c170@nixpkgs.nixlore.dev>
In-Reply-To: <500627@nixpkgs.nixlore.dev>
References: <500627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500627/commits/7bc57a43c170eaecf8dc385d8fee05a6e574b6b7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-databaselibrary/default.nix               | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
index 6e8b52c11cb7..bf12e9b89d7c 100644
--- a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   robotframework,
   robotframework-assertion-engine,
+  sqlparse,
   pytestCheckHook,
 }:
 
@@ -20,14 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-RGTx5Xn40MHr5M6DUb3dkR2OU7B0JKuFYP1o18o3Ct4=";
   };
 
-  nativeBuildInputs = [
-    robotframework
+  build-system = [
     setuptools
   ];
 
   propagatedBuildInputs = [
     robotframework
     robotframework-assertion-engine
+    sqlparse
   ];
 
   pythonImportsCheck = [ "DatabaseLibrary" ];
