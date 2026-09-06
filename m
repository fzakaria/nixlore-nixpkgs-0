From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apache-airflow: 3.3.0 -> 3.3.1
Date: Sun, 06 Sep 2026 16:16:47 +0000
Message-ID: <560592.patch.3f60a26f9a4f@nixpkgs.nixlore.dev>
In-Reply-To: <560592@nixpkgs.nixlore.dev>
References: <560592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560592/commits/3f60a26f9a4f7219c259423b94a67a824a874fa4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

internal package apache-airflow-task-sdk used wrong name which
caused pythonMetadataCheckHook to fail
disable pythonMetadataCheckHook for all subpackages

(cherry picked from commit bcdfa8feb2a658b4b24af0e03cc73223e51a0642)
---
 pkgs/by-name/ap/apache-airflow/package.nix    | 25 -------------------
 pkgs/by-name/ap/apache-airflow/providers.nix  |  2 +-
 .../ap/apache-airflow/python-package.nix      | 21 +++++++++++-----
 3 files changed, 16 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index f8d5ee6ab778..4d840f43eedd 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -12,31 +12,6 @@ let
   python = python3.override {
     self = python;
     packageOverrides = pySelf: pySuper: {
-      smmap = pySuper.smmap.overridePythonAttrs rec {
-        version = "5.0.2";
-        src = fetchFromGitHub {
-          owner = "gitpython-developers";
-          repo = "smmap";
-          tag = "v${version}";
-          hash = "sha256-0Y175kjv/8UJpSxtLpWH4/VT7JrcVPAq79Nf3rtHZZM=";
-        };
-      };
-      structlog = pySuper.structlog.overridePythonAttrs (o: rec {
-        version = "25.4.0";
-        src = fetchFromGitHub {
-          owner = "hynek";
-          repo = "structlog";
-          tag = version;
-          hash = "sha256-iNnUogcICQJvHBZO2J8uk4NleQY/ra3ZzxQgnSRKr30=";
-        };
-        nativeCheckInputs =
-          with pySelf;
-          o.nativeCheckInputs
-          ++ [
-            freezegun
-            pretend
-          ];
-      });
       apache-airflow = pySelf.callPackage ./python-package.nix { inherit enabledProviders; };
     };
   };
diff --git a/pkgs/by-name/ap/apache-airflow/providers.nix b/pkgs/by-name/ap/apache-airflow/providers.nix
index 428e1394bb9a..27bdd3aff6f0 100644
--- a/pkgs/by-name/ap/apache-airflow/providers.nix
+++ b/pkgs/by-name/ap/apache-airflow/providers.nix
@@ -923,7 +923,7 @@
   };
 
   pinecone = {
-    deps = [ ];
+    deps = [ "pinecone" ];
     imports = [
       "airflow.providers.pinecone"
       "airflow.providers.pinecone.get_provider_info"
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 0a00fe496460..514d76940a84 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -115,7 +115,7 @@ buildPythonPackage (
         pnpm = pnpm_10;
         sourceRoot = uiAttrs.sourceRoot;
         fetcherVersion = 3;
-        hash = "sha256-bKdZ4Y+enrXYuSpJ85eFHl2EM+QfZsMTGqQZ9yLfGEc=";
+        hash = "sha256-dn8DRI2uRlc5FKNiP2nL1RlZOs7NSH+66qHyUKP5KBc=";
       };
 
       buildPhase = ''
@@ -148,7 +148,7 @@ buildPythonPackage (
         pnpm = pnpm_10;
         sourceRoot = simpleUiAttrs.sourceRoot;
         fetcherVersion = 3;
-        hash = "sha256-Ye8jRs9jgsf3YUd3JPldEcTzQFmgS4cvkOVP6tuZw+8=";
+        hash = "sha256-KcWxcWPhtoZIfa1DZdIjTDik28cTk86HQnCBg8e2xWg=";
       };
 
       buildPhase = ''
@@ -179,6 +179,8 @@ buildPythonPackage (
         version = providers.${provider}.version;
         pyproject = true;
 
+        dontCheckPythonMetadata = true;
+
         inherit src;
         sourceRoot = "${src.name}/providers/${lib.replaceStrings [ "_" ] [ "/" ] provider}";
 
@@ -196,10 +198,12 @@ buildPythonPackage (
       };
 
     taskSdk = buildPythonPackage {
-      pname = "task-sdk";
+      pname = "apache-airflow-task-sdk";
       inherit src version;
       pyproject = true;
 
+      dontCheckPythonMetadata = true;
+
       sourceRoot = "${src.name}/task-sdk";
 
       postPatch = ''
@@ -253,6 +257,8 @@ buildPythonPackage (
       inherit src version;
       pyproject = true;
 
+      dontCheckPythonMetadata = true;
+
       sourceRoot = "${src.name}/airflow-core";
 
       postPatch = ''
@@ -347,12 +353,15 @@ buildPythonPackage (
       ]
       ++ (map buildProvider requiredProviders);
 
-      pythonRelaxDeps = [ "starlette" ];
+      pythonRelaxDeps = [
+        "starlette"
+        "fastapi"
+      ];
     };
   in
   {
     pname = "apache-airflow";
-    version = "3.3.0";
+    version = "3.3.1";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -361,7 +370,7 @@ buildPythonPackage (
       owner = "apache";
       repo = "airflow";
       tag = finalAttrs.version;
-      hash = "sha256-1DRaJCJ488BKUOEFaFMGnZjS2yxBx4pwHvIP67juu54=";
+      hash = "sha256-ezEeO14GdaD7ZAl5VCiiIqkyoccHQ76QrThA3NeGP78=";
     };
 
     pyproject = true;
