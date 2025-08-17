From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] apache-airflow: refactor
Date: Sun, 17 Aug 2025 11:42:09 +0000
Message-ID: <434461.patch.8626fc4fd8c6@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/8626fc4fd8c6108ed3576febd43ad34567bc3674
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use replace-fail, tag and sort some deps and use
writableTmpDirAsHomeHook.
---
 pkgs/by-name/ap/apache-airflow/package.nix        |  6 +++---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 13 ++++++-------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index ba341a97bdf5..2565d93106c5 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -55,7 +55,7 @@ let
         ];
         postPatch = ''
           substituteInPlace connexion/__init__.py \
-            --replace "2020.0.dev1" "${version}"
+            --replace-fail "2020.0.dev1" "${version}"
         '';
       };
       werkzeug = pySuper.werkzeug.overridePythonAttrs rec {
@@ -155,7 +155,7 @@ let
         # with pytest-httpbin 1.x
         preCheck = ''
           substituteInPlace pyproject.toml \
-            --replace '[tool.pytest.ini_options]' '[tool.notpytest.ini_options]'
+            --replace-fail '[tool.pytest.ini_options]' '[tool.notpytest.ini_options]'
         '';
       };
       pytest-httpbin = pySuper.pytest-httpbin.overridePythonAttrs rec {
@@ -221,7 +221,7 @@ let
         src = fetchFromGitHub {
           owner = "gitpython-developers";
           repo = "smmap";
-          rev = "refs/tags/v${version}";
+          tag = "v${version}";
           hash = "sha256-0Y175kjv/8UJpSxtLpWH4/VT7JrcVPAq79Nf3rtHZZM=";
         };
       };
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index bce488ed44ec..2f5dab9fb159 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   writeScript,
+  writableTmpDirAsHomeHook,
 
   # javascript
   fetchYarnDeps,
@@ -92,10 +93,10 @@ let
     };
 
     nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
       nodejs
       webpack-cli
+      yarnBuildHook
+      yarnConfigHook
     ];
 
     # The webpack license plugin tries to create /3rd-party-licenses when given the
@@ -205,7 +206,9 @@ buildPythonPackage rec {
   src = airflow-src;
   pyproject = true;
 
-  nativeBuildInputs = [ hatchling ];
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  build-system = [ hatchling ];
 
   dependencies = [
     alembic
@@ -283,8 +286,6 @@ buildPythonPackage rec {
 
   postInstall = ''
     cp -rv ${airflow-frontend}/static/dist $out/${python.sitePackages}/airflow/www/static
-    # Needed for pythonImportsCheck below
-    export HOME=$(mktemp -d)
   '';
 
   pythonImportsCheck = [
@@ -293,9 +294,7 @@ buildPythonPackage rec {
   ++ providerImports;
 
   preCheck = ''
-    export AIRFLOW_HOME=$HOME
     export AIRFLOW__CORE__UNIT_TEST_MODE=True
-    export AIRFLOW_DB="$HOME/airflow.db"
     export PATH=$PATH:$out/bin
   '';
 
