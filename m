From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycflow2dot: fix build
Date: Thu, 27 Aug 2026 15:43:58 +0000
Message-ID: <557090.patch.c95659cdd102@nixpkgs.nixlore.dev>
In-Reply-To: <557090@nixpkgs.nixlore.dev>
References: <557090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557090/commits/c95659cdd102fcddb320da19c09b1e9188d9881f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycflow2dot/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycflow2dot/default.nix b/pkgs/development/python-modules/pycflow2dot/default.nix
index 13b1082b1457..9d0d64a94917 100644
--- a/pkgs/development/python-modules/pycflow2dot/default.nix
+++ b/pkgs/development/python-modules/pycflow2dot/default.nix
@@ -6,28 +6,34 @@
   graphviz,
   pydot,
   networkx,
+  pkg-resources-backport,
+  setuptools,
   which,
 }:
 
 buildPythonPackage rec {
   pname = "pycflow2dot";
   version = "0.2.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1zm8x2pd0q6zza0fw7hg9g1qvybfnjq6ql9b8mh2fc45l7l25655";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cflow
     graphviz
     pydot
+    pkg-resources-backport
     networkx
     which
   ];
 
   pythonImportsCheck = [ "pycflow2dot" ];
+
   checkPhase = ''
     cd tests
     export PATH=$out/bin:$PATH
@@ -36,9 +42,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Layout C call graphs from cflow using GraphViz dot";
-    mainProgram = "cflow2dot";
     homepage = "https://github.com/johnyf/pycflow2dot";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    mainProgram = "cflow2dot";
   };
 }
