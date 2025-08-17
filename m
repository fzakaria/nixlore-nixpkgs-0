From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] apache-airflow: 3.1.0 -> 3.1.5
Date: Sun, 17 Aug 2025 11:42:16 +0000
Message-ID: <434461.patch.acd825e7746b@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/acd825e7746b750be7e5ac12d78cf7d06268a41e
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/providers.nix  | 11 +++++-----
 .../ap/apache-airflow/python-package.nix      | 20 ++++++++++++++-----
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/providers.nix b/pkgs/by-name/ap/apache-airflow/providers.nix
index a33d6fd234d1..24698f9536fb 100644
--- a/pkgs/by-name/ap/apache-airflow/providers.nix
+++ b/pkgs/by-name/ap/apache-airflow/providers.nix
@@ -209,13 +209,13 @@
   common_compat = {
     deps = [ ];
     imports = [ "airflow.providers.common.compat.get_provider_info" ];
-    version = "1.7.3";
+    version = "1.7.4";
   };
 
   common_io = {
     deps = [ ];
     imports = [ "airflow.providers.common.io.get_provider_info" ];
-    version = "1.6.2";
+    version = "1.6.3";
   };
 
   common_messaging = {
@@ -233,7 +233,7 @@
       "sqlparse"
     ];
     imports = [ "airflow.providers.common.sql.get_provider_info" ];
-    version = "1.28.0";
+    version = "1.28.1";
   };
 
   databricks = {
@@ -377,6 +377,7 @@
       "google-cloud-monitoring"
       "google-cloud-pubsub"
       "google-cloud-redis"
+      "google-cloud-run"
       "google-cloud-secret-manager"
       "google-cloud-spanner"
       "google-cloud-speech"
@@ -709,7 +710,7 @@
   smtp = {
     deps = [ ];
     imports = [ "airflow.providers.smtp.get_provider_info" ];
-    version = "2.2.1";
+    version = "2.3.1";
   };
 
   snowflake = {
@@ -741,7 +742,7 @@
   standard = {
     deps = [ ];
     imports = [ "airflow.providers.standard.get_provider_info" ];
-    version = "1.7.0";
+    version = "1.9.0";
   };
 
   tableau = {
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index a83ccef41919..f5a26cd82234 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -17,6 +17,7 @@
   argcomplete,
   asgiref,
   attrs,
+  babel,
   buildPythonPackage,
   cadwyn,
   colorlog,
@@ -82,17 +83,18 @@
   typing-extensions,
   universal-pathlib,
   uuid6,
+  uvicorn,
 
   enabledProviders,
 }:
 let
-  version = "3.1.0";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "airflow";
     tag = version;
-    hash = "sha256-bg7PYW2xjDVWgBr8IduF+duIm5QnM23E23zY+fcKkns=";
+    hash = "sha256-C6QujoXUHN3xLHjLhjgcecdT1VQQMQ9v2f3x97i0NpM=";
   };
 
   airflowUi = stdenv.mkDerivation rec {
@@ -110,7 +112,7 @@ let
       pname = "airflow-ui";
       inherit sourceRoot src version;
       fetcherVersion = 1;
-      hash = "sha256-bGWt9KKvseuwDe7I+GbAUGUz3yGjDA2semKX5EmoNPM=";
+      hash = "sha256-oB6fbQ9FwBJNkbXVN1ovMYvegbmyG1xDSYBYqHKKh+M=";
     };
 
     buildPhase = ''
@@ -139,7 +141,7 @@ let
       pname = "simple-auth-manager-ui";
       inherit sourceRoot src version;
       fetcherVersion = 1;
-      hash = "sha256-XXA6Ynxvt/KnVT8EsV4z5Nxd5QejZO8iDDEcS04B57A=";
+      hash = "sha256-rUmrDHdC/Pqpe9njAM7cmoBLuPSgh36yLCT9j8ImN58=";
     };
 
     buildPhase = ''
@@ -242,6 +244,7 @@ let
       lockfile
       methodtools
       msgspec
+      natsort
       opentelemetry-api
       opentelemetry-exporter-otlp
       packaging
@@ -275,8 +278,15 @@ let
       typing-extensions
       universal-pathlib
       uuid6
+      uvicorn
     ]
     ++ (map buildProvider requiredProviders);
+
+    pythonRelaxDeps = [
+      # Temporary to fix CI only:
+      # https://github.com/apache/airflow/commit/c474be9ff06cf16bf96f93de9a09e30ffc476bee
+      "fastapi"
+    ];
   };
 
   taskSdk = buildPythonPackage {
@@ -298,6 +308,7 @@ let
     dependencies = [
       asgiref
       attrs
+      babel
       colorlog
       fsspec
       greenback
@@ -346,7 +357,6 @@ buildPythonPackage rec {
 
   dependencies = [
     airflowCore # subpackage from airflow src
-    natsort
     taskSdk # subpackage from airflow src
   ]
   ++ (map buildProvider enabledProviders);
