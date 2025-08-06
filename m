From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.python-stdnum: 1.20 -> 2.1
Date: Wed, 06 Aug 2025 18:38:54 +0000
Message-ID: <431534.patch.42e35b79728c@nixpkgs.nixlore.dev>
In-Reply-To: <431534@nixpkgs.nixlore.dev>
References: <431534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431534/commits/42e35b79728c2514ca8d1f1608af59876d72802c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/arthurdejong/python-stdnum/blob/2.1/ChangeLog
---
 .../python-modules/python-stdnum/default.nix         | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-stdnum/default.nix b/pkgs/development/python-modules/python-stdnum/default.nix
index c7acea928a81..cf0c31466010 100644
--- a/pkgs/development/python-modules/python-stdnum/default.nix
+++ b/pkgs/development/python-modules/python-stdnum/default.nix
@@ -4,24 +4,22 @@
   fetchPypi,
   pytestCheckHook,
   pytest-cov-stub,
-  pythonOlder,
   setuptools,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "python-stdnum";
-  version = "1.20";
+  version = "2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-rSos8usCXeQIIQI182tK4xJS3jGGJAzKqBJuEXy4JpA=";
+    pname = "python_stdnum";
+    inherit version;
+    hash = "sha256-awFkWWnrPf1VBhoBFNWTdTzZ5lPOqQgxmLfuoSZEOXo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pytestCheckHook
