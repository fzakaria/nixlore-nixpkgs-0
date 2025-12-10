From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-admin: 1.6.1 -> 2.0.2
Date: Wed, 10 Dec 2025 17:37:00 +0000
Message-ID: <469660.patch.86bac5c9b6bd@nixpkgs.nixlore.dev>
In-Reply-To: <469660@nixpkgs.nixlore.dev>
References: <469660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469660/commits/86bac5c9b6bde4a688fc3a59326317e83e05f365
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-admin/default.nix    | 156 ++++++++++++------
 1 file changed, 108 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index 567b9749db0c..ba4da57f2436 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -1,100 +1,160 @@
 {
-  lib,
-  azure-storage-blob,
   buildPythonPackage,
-  fetchpatch,
   fetchFromGitHub,
+  flit-core,
+  lib,
+  pythonOlder,
+  # dependencies
   flask,
-  flask-mongoengine,
+  jinja2,
+  markupsafe,
+  werkzeug,
+  wtforms,
+  typing-extensions,
+  # optional dependencies
+  # sqlalchemy
   flask-sqlalchemy,
+  sqlalchemy,
+  # sqlalchemy-with-utils
+  arrow,
+  colour,
+  email-validator,
+  sqlalchemy-citext,
+  sqlalchemy-utils,
+  # geoalchemy
   geoalchemy2,
+  shapely,
+  # pymongo
+  pymongo,
+  # mongoengine
   mongoengine,
+  # peewee
+  peewee,
+  wtf-peewee,
+  # s3
+  boto3,
+  # azure-blob-storage
+  azure-storage-blob,
+  # images
   pillow,
+  # export
+  tablib,
+  # rediscli
+  redis,
+  # translation
+  flask-babel,
+  # checks
+  beautifulsoup4,
+  moto,
   psycopg2,
-  pymongo,
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  shapely,
-  sqlalchemy,
-  wtf-peewee,
-  wtforms,
 }:
 
 buildPythonPackage rec {
   pname = "flask-admin";
-  version = "1.6.1";
+  version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "flask-admin";
     repo = "flask-admin";
     tag = "v${version}";
-    hash = "sha256-L8Q9uPpoen6ZvuF2bithCMSgc6X5khD1EqH2FJPspZc=";
+    hash = "sha256-HjK+ddMtT8QJ/KSFj9v28jflf2f6M+Gx1rJjCdWUUFM=";
   };
 
-  patches = [
-    # https://github.com/flask-admin/flask-admin/pull/2374
-    (fetchpatch {
-      name = "pillow-10-compatibility.patch";
-      url = "https://github.com/flask-admin/flask-admin/commit/96b92deef8b087e86a9dc3e84381d254ea5c0342.patch";
-      hash = "sha256-iR5kxyeZaEyved5InZuPmcglTD77zW18/eSHGwOuW40=";
-    })
-  ];
-
-  build-system = [ setuptools ];
+  build-system = [ flit-core ];
 
   dependencies = [
     flask
+    jinja2
+    markupsafe
+    werkzeug
     wtforms
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    typing-extensions
   ];
 
   optional-dependencies = {
-    azure = [ azure-storage-blob ];
+    sqlalchemy = [
+      flask-sqlalchemy
+      sqlalchemy
+    ];
+    sqlalchemy-with-utils = optional-dependencies.sqlalchemy ++ [
+      arrow
+      colour
+      email-validator
+      sqlalchemy-citext
+      sqlalchemy-utils
+    ];
+    geoalchemy = optional-dependencies.sqlalchemy ++ [
+      geoalchemy2
+      shapely
+    ];
+    pymongo = [ pymongo ];
+    mongoengine = [ mongoengine ];
+    peewee = [
+      peewee
+      wtf-peewee
+    ];
+    s3 = [ boto3 ];
+    azure-blob-storage = [ azure-storage-blob ];
+    images = [ pillow ];
+    export = [ tablib ];
+    rediscli = [ redis ];
+    translation = [ flask-babel ];
+    all = lib.flatten [
+      optional-dependencies.sqlalchemy
+      optional-dependencies.sqlalchemy-with-utils
+      optional-dependencies.geoalchemy
+      optional-dependencies.pymongo
+      optional-dependencies.mongoengine
+      optional-dependencies.peewee
+      optional-dependencies.s3
+      optional-dependencies.azure-blob-storage
+      optional-dependencies.images
+      optional-dependencies.export
+      optional-dependencies.rediscli
+      optional-dependencies.translation
+    ];
   };
 
   nativeCheckInputs = [
-    pillow
-    mongoengine
-    pymongo
-    wtf-peewee
-    sqlalchemy
-    flask-mongoengine
-    flask-sqlalchemy
-    # flask-babelex # broken and removed
-    shapely
-    geoalchemy2
+    beautifulsoup4
+    moto
     psycopg2
     pytestCheckHook
+  ]
+  ++ lib.flatten [
+    optional-dependencies.sqlalchemy-with-utils
+    optional-dependencies.mongoengine
+    optional-dependencies.peewee
+    optional-dependencies.images
+    optional-dependencies.export
+    optional-dependencies.translation
+    flask.optional-dependencies.async
   ];
 
   disabledTestPaths = [
-    # depends on flask-babelex
-    "flask_admin/tests/sqla/test_basic.py"
-    "flask_admin/tests/sqla/test_form_rules.py"
-    "flask_admin/tests/sqla/test_multi_pk.py"
-    "flask_admin/tests/sqla/test_postgres.py"
-    "flask_admin/tests/sqla/test_translation.py"
-    # broken
-    "flask_admin/tests/sqla/test_inlineform.py"
-    "flask_admin/tests/test_model.py"
-    "flask_admin/tests/fileadmin/test_fileadmin.py"
     # requires database
     "flask_admin/tests/geoa/test_basic.py"
     "flask_admin/tests/pymongo/test_basic.py"
     "flask_admin/tests/mongoengine/test_basic.py"
     "flask_admin/tests/peeweemodel/test_basic.py"
+    "flask_admin/tests/sqla/test_postgres.py"
+    # requires internet
+    "flask_admin/tests/fileadmin/test_fileadmin_azure.py"
   ];
 
   pythonImportsCheck = [ "flask_admin" ];
 
-  meta = with lib; {
+  meta = {
     description = "Admin interface framework for Flask";
     homepage = "https://github.com/flask-admin/flask-admin/";
     changelog = "https://github.com/flask-admin/flask-admin/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nickcao ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 }
