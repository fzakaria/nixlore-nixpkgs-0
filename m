From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.astral: modernize
Date: Fri, 15 Aug 2025 00:04:35 +0000
Message-ID: <433844.patch.462f4816d453@nixpkgs.nixlore.dev>
In-Reply-To: <433844@nixpkgs.nixlore.dev>
References: <433844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433844/commits/462f4816d453562a4a45060f808c216ba36ff308
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astral/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/astral/default.nix b/pkgs/development/python-modules/astral/default.nix
index b51cee7083bb..ed996b727c26 100644
--- a/pkgs/development/python-modules/astral/default.nix
+++ b/pkgs/development/python-modules/astral/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # build
   poetry-core,
@@ -15,26 +14,26 @@
 buildPythonPackage rec {
   pname = "astral";
   version = "3.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-m3w7QS6eadFyz7JL4Oat3MnxvQGijbi+vmbXXMxTPYg=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [
     freezegun
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "astral" ];
+
   meta = with lib; {
-    changelog = "https://github.com/sffjunkie/astral/releases/tag/${version}";
     description = "Calculations for the position of the sun and the moon";
     homepage = "https://github.com/sffjunkie/astral/";
+    changelog = "https://github.com/sffjunkie/astral/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ flokli ];
   };
