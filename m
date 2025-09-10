From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-appbuilder: 4.8.0 -> 5.0.2
Date: Wed, 10 Sep 2025 11:47:52 +0000
Message-ID: <441745.patch.71eacceff5aa@nixpkgs.nixlore.dev>
In-Reply-To: <441745@nixpkgs.nixlore.dev>
References: <441745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441745/commits/71eacceff5aa3c0f15d14212cb94de19183fb041
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-appbuilder/default.nix              | 30 ++++++++-----------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
index 8203e26e075a..c789b85b492b 100644
--- a/pkgs/development/python-modules/flask-appbuilder/default.nix
+++ b/pkgs/development/python-modules/flask-appbuilder/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   apispec,
   colorama,
   click,
@@ -18,24 +18,23 @@
   marshmallow,
   marshmallow-sqlalchemy,
   python-dateutil,
-  pythonOlder,
   prison,
   pyjwt,
-  pyyaml,
   sqlalchemy-utils,
+  wtforms,
+  werkzeug,
 }:
 
 buildPythonPackage rec {
   pname = "flask-appbuilder";
-  version = "4.8.0";
+  version = "5.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "Flask-AppBuilder";
-    inherit version;
-    hash = "sha256-MrkDcUCNgHzHnTM3DJenPXOP7HLTTthD/YBtupNprhM=";
+  src = fetchFromGitHub {
+    owner = "dpgaspar";
+    repo = "Flask-AppBuilder";
+    tag = "v${version}";
+    hash = "sha256-Klj36981KbtOHTyl2QcFvSYYkw2qU2feen8KbS5+aXg=";
   };
 
   propagatedBuildInputs = [
@@ -57,18 +56,15 @@ buildPythonPackage rec {
     python-dateutil
     prison
     pyjwt
-    pyyaml
     sqlalchemy-utils
+    wtforms
+    werkzeug
   ]
   ++ apispec.optional-dependencies.yaml;
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "apispec[yaml]>=3.3, <6" "apispec[yaml]" \
-      --replace "Flask-SQLAlchemy>=2.4, <3" "Flask-SQLAlchemy" \
-      --replace "Flask-Babel>=1, <3" "Flask-Babel" \
-      --replace "marshmallow-sqlalchemy>=0.22.0, <0.27.0" "marshmallow-sqlalchemy" \
-      --replace "prison>=0.2.1, <1.0.0" "prison"
+      --replace-fail "prison>=0.2.1, <1.0.0" "prison"
   '';
 
   # Majority of tests require network access or mongo
@@ -82,7 +78,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/dpgaspar/Flask-AppBuilder/blob/v${version}/CHANGELOG.rst";
     license = licenses.bsd3;
     maintainers = [ ];
-    # Support for flask-sqlalchemy >= 3.0 is missing, https://github.com/dpgaspar/Flask-AppBuilder/pull/1940
-    broken = true;
   };
 }
