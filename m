From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-swagger-ui: modernize
Date: Fri, 23 Oct 2026 21:30:36 +0000
Message-ID: <578058.patch.ff583290b82c@nixpkgs.nixlore.dev>
In-Reply-To: <578058@nixpkgs.nixlore.dev>
References: <578058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578058/commits/ff583290b82c95dd9e60a295642e89df16bee7eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-swagger-ui/default.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index 1fa4b24f535d..e4cfcbfa2ce4 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchPypi,
   flask,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "flask-swagger-ui";
   version = "5.32.14";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "flask_swagger_ui";
@@ -16,14 +17,18 @@ buildPythonPackage rec {
     hash = "sha256-p3lUxjMu7Q+SaCt71+90n2MSf3NlqEqaimh+JvzEOg4=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [ flask ];
+
   doCheck = false; # there are no tests
 
-  propagatedBuildInputs = [ flask ];
+  pythonImportsCheck = [ "flask_swagger_ui" ];
 
   meta = {
+    description = "Swagger UI blueprint for Flask";
     homepage = "https://github.com/sveint/flask-swagger-ui";
     license = lib.licenses.mit;
-    description = "Swagger UI blueprint for Flask";
     maintainers = with lib.maintainers; [ vanschelven ];
   };
 }
