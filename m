From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] expliot: modernize
Date: Thu, 11 Sep 2025 21:32:55 +0000
Message-ID: <442199.patch.8d22831c95a8@nixpkgs.nixlore.dev>
In-Reply-To: <442199@nixpkgs.nixlore.dev>
References: <442199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442199/commits/8d22831c95a8b57a8472727ea1714e4ba5597741
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expliot/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ex/expliot/package.nix b/pkgs/by-name/ex/expliot/package.nix
index 68ff6ea92f53..e1d295183ec7 100644
--- a/pkgs/by-name/ex/expliot/package.nix
+++ b/pkgs/by-name/ex/expliot/package.nix
@@ -24,12 +24,12 @@ with py.pkgs;
 buildPythonApplication rec {
   pname = "expliot";
   version = "0.9.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "expliot_framework";
     repo = "expliot";
-    rev = version;
+    tag = version;
     hash = "sha256-7Cuj3YKKwDxP2KKueJR9ZO5Bduv+lw0Y87Rw4b0jbGY=";
   };
 
@@ -42,10 +42,9 @@ buildPythonApplication rec {
     "zeroconf"
   ];
 
-  nativeBuildInputs = [
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiocoap
     awsiotpythonsdk
     bluepy
@@ -67,13 +66,10 @@ buildPythonApplication rec {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "expliot"
-  ];
+  pythonImportsCheck = [ "expliot" ];
 
   meta = with lib; {
     description = "IoT security testing and exploitation framework";
-    mainProgram = "expliot";
     longDescription = ''
       EXPLIoT is a Framework for security testing and exploiting IoT
       products and IoT infrastructure. It provides a set of plugins
@@ -83,7 +79,8 @@ buildPythonApplication rec {
       purpose of the framework i.e. IoT exploitation.
     '';
     homepage = "https://expliot.readthedocs.io/";
-    license = with licenses; [ agpl3Plus ];
+    license = licenses.agpl3Plus;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "expliot";
   };
 }
