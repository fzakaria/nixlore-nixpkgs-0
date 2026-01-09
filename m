From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.validobj: modernize
Date: Fri, 09 Jan 2026 20:46:29 +0000
Message-ID: <478526.patch.058f2349e78f@nixpkgs.nixlore.dev>
In-Reply-To: <478526@nixpkgs.nixlore.dev>
References: <478526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478526/commits/058f2349e78f2fe0c0c5857fb6639d37f6ef7f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/validobj/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
index b7f732e3cac4..360e6270b2d2 100644
--- a/pkgs/development/python-modules/validobj/default.nix
+++ b/pkgs/development/python-modules/validobj/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  flit,
+  flit-core,
   hypothesis,
   pytestCheckHook,
 }:
@@ -10,14 +10,14 @@
 buildPythonPackage rec {
   pname = "validobj";
   version = "1.6";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dXUvInNYkl10zdGQhJ6h1JqCNlZ+VsvwnEMb2xj6qOA=";
   };
 
-  nativeBuildInputs = [ flit ];
+  build-system = [ flit-core ];
 
   nativeCheckInputs = [
     hypothesis
@@ -27,9 +27,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "validobj" ];
 
   meta = {
-    description = "Validobj is library that takes semistructured data (for example JSON and YAML configuration files) and converts it to more structured Python objects";
+    description = "Library that takes semistructured data (for example JSON and YAML configuration files) and converts it to more structured Python objects";
     homepage = "https://github.com/Zaharid/validobj";
-    license = with lib.licenses; [ mit ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
 }
