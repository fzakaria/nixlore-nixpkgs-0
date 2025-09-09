From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.avidtools: modernize
Date: Tue, 09 Sep 2025 18:02:34 +0000
Message-ID: <441539.patch.5a6c726111fc@nixpkgs.nixlore.dev>
In-Reply-To: <441539@nixpkgs.nixlore.dev>
References: <441539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441539/commits/5a6c726111fcdde30e70b9404f0e2b044107aaaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/avidtools/default.nix           | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/avidtools/default.nix b/pkgs/development/python-modules/avidtools/default.nix
index df5454e11cbd..45a05753a10b 100644
--- a/pkgs/development/python-modules/avidtools/default.nix
+++ b/pkgs/development/python-modules/avidtools/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  datetime,
   fetchPypi,
   nvdlib,
+  poetry-core,
   pydantic,
   pythonOlder,
-  setuptools,
   typing-extensions,
 }:
 
@@ -15,21 +14,16 @@ buildPythonPackage rec {
   version = "0.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.12";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rYkA/+YfFhrS/WSx+jUWCsXDjp03aMoMiGdXeK3Kf4M=";
   };
 
-  postPatch = ''
-    sed -i "/'typing'/d" setup.py
-  '';
+  build-system = [ poetry-core ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    datetime
+  dependencies = [
     nvdlib
     pydantic
     typing-extensions
