From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.fountains: 2.2.0 -> 3.0.0
Date: Mon, 22 Sep 2025 09:57:05 +0000
Message-ID: <445183.patch.11f5d5108e76@nixpkgs.nixlore.dev>
In-Reply-To: <445183@nixpkgs.nixlore.dev>
References: <445183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445183/commits/11f5d5108e76272dcf5266284b3c13d187750536
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fountains/default.nix      | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/fountains/default.nix b/pkgs/development/python-modules/fountains/default.nix
index 8a5e4e923dfe..8d789b9b7c4c 100644
--- a/pkgs/development/python-modules/fountains/default.nix
+++ b/pkgs/development/python-modules/fountains/default.nix
@@ -3,29 +3,22 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  wheel,
   bitlist,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "fountains";
-  version = "2.2.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  version = "3.0.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MhOQ4pemxmjfp7Uy5hLA8i8BBI5QbvD4EjEcKMM/u3I=";
+    hash = "sha256-kRu+jCKRfkH0URNuYvTF3TF1WslyfeE2EHE1VLCMyys=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ bitlist ];
+  dependencies = [ bitlist ];
 
   # Module has no test
   doCheck = false;
@@ -35,7 +28,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for generating and embedding data for unit testing";
     homepage = "https://github.com/reity/fountains";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
