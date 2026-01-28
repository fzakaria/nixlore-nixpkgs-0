From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.djangoql: modernize
Date: Wed, 28 Jan 2026 22:10:09 +0000
Message-ID: <484877.patch.455476e450b5@nixpkgs.nixlore.dev>
In-Reply-To: <484877@nixpkgs.nixlore.dev>
References: <484877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484877/commits/455476e450b55ba234106b8db3ab62145c83a643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djangoql/default.nix          | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/djangoql/default.nix b/pkgs/development/python-modules/djangoql/default.nix
index e654fbbc6df1..3204f1ba6bf6 100644
--- a/pkgs/development/python-modules/djangoql/default.nix
+++ b/pkgs/development/python-modules/djangoql/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   python,
   django,
+  setuptools,
   ply,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "djangoql";
   version = "0.19.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-vOCdUoV4V7InRPkyQfFtXGKhsRing04civoUvruWTu4=";
   };
 
-  propagatedBuildInputs = [ ply ];
+  build-system = [ setuptools ];
+
+  dependencies = [ ply ];
 
   nativeCheckInputs = [ django ];
 
@@ -26,10 +29,13 @@ buildPythonPackage rec {
     ${python.executable} test_project/manage.py test core.tests
   '';
 
+  pythonImportsCheck = [ "djangoql" ];
+
   meta = {
     description = "Advanced search language for Django";
     homepage = "https://github.com/ivelum/djangoql";
+    changelog = "https://github.com/ivelum/djangoql/blob/master/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ erikarvstedt ];
   };
-}
+})
