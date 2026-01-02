From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pypykatz: modernize
Date: Fri, 02 Jan 2026 19:46:30 +0000
Message-ID: <476350.patch.031d8ac58b04@nixpkgs.nixlore.dev>
In-Reply-To: <476350@nixpkgs.nixlore.dev>
References: <476350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476350/commits/031d8ac58b04b0d213fe96cfcd4e5e0cd16c6c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypykatz/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pypykatz/default.nix b/pkgs/development/python-modules/pypykatz/default.nix
index 156974ed6a7e..9208133376f0 100644
--- a/pkgs/development/python-modules/pypykatz/default.nix
+++ b/pkgs/development/python-modules/pypykatz/default.nix
@@ -8,23 +8,23 @@
   minidump,
   minikerberos,
   msldap,
-  pythonOlder,
+  setuptools,
   winsspi,
 }:
 
 buildPythonPackage rec {
   pname = "pypykatz";
   version = "0.6.13";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-+T1E/Dk4OcXa8vBhspuB/8V23TORsXXetZpylW25SJM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aesedb
     aiosmb
     aiowinreg
@@ -41,10 +41,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Mimikatz implementation in Python";
-    mainProgram = "pypykatz";
     homepage = "https://github.com/skelsec/pypykatz";
     changelog = "https://github.com/skelsec/pypykatz/releases/tag/${version}";
-    license = with lib.licenses; [ mit ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pypykatz";
   };
 }
