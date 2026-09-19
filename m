From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-airflow: 3.3.1 -> 3.3.2
Date: Sat, 19 Sep 2026 11:11:10 +0000
Message-ID: <564891.patch.7fab5b517750@nixpkgs.nixlore.dev>
In-Reply-To: <564891@nixpkgs.nixlore.dev>
References: <564891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564891/commits/7fab5b517750878ca9408cba2d31ce2ea60c7309
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apache-airflow/python-package.nix      | 63 +++++++++++++++----
 1 file changed, 50 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 514d76940a84..c746d2db8985 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -80,6 +80,7 @@
   tenacity,
   termcolor,
   tomli,
+  tomlkit,
   trove-classifiers,
   types-requests,
   typing-extensions,
@@ -115,7 +116,7 @@ buildPythonPackage (
         pnpm = pnpm_10;
         sourceRoot = uiAttrs.sourceRoot;
         fetcherVersion = 3;
-        hash = "sha256-dn8DRI2uRlc5FKNiP2nL1RlZOs7NSH+66qHyUKP5KBc=";
+        hash = "sha256-+f/AcJSQyvu3YCT6p4wvbNXz/xM0WN8N+MWT7iLlFEk=";
       };
 
       buildPhase = ''
@@ -148,7 +149,7 @@ buildPythonPackage (
         pnpm = pnpm_10;
         sourceRoot = simpleUiAttrs.sourceRoot;
         fetcherVersion = 3;
-        hash = "sha256-KcWxcWPhtoZIfa1DZdIjTDik28cTk86HQnCBg8e2xWg=";
+        hash = "sha256-jLCTKdBdKQufVWQ1XRzOVN4jVC0YAcP+jnz5R966zUY=";
       };
 
       buildPhase = ''
@@ -181,20 +182,37 @@ buildPythonPackage (
 
         dontCheckPythonMetadata = true;
 
+        dontCheckRuntimeDeps = true;
+
         inherit src;
         sourceRoot = "${src.name}/providers/${lib.replaceStrings [ "_" ] [ "/" ] provider}";
 
-        buildInputs = [ flit-core ];
+        postPatch = ''
+          # relax dependencies
+          sed -i -E 's/"flit_core==[^"]+"/"flit_core"/' pyproject.toml
+          sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
+          sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
+          sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
+          sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
+          sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
+          sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
+        '';
+
+        build-system = [
+          flit-core
+          hatchling
+          packaging
+          pathspec
+          pluggy
+          tomlkit
+          trove-classifiers
+        ];
 
         dependencies = map (dep: python.pkgs.${dep}) providers.${provider}.deps;
 
         pythonRemoveDeps = [
           "apache-airflow"
         ];
-
-        pythonRelaxDeps = [
-          "flit-core"
-        ];
       };
 
     taskSdk = buildPythonPackage {
@@ -213,8 +231,10 @@ buildPythonPackage (
         # relax dependencies
         sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
         sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
         sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
+        sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
+        sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
+        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
 
         # task-sdk needs config.yml from core subpackage
         mkdir -p src/airflow/config_templates
@@ -223,6 +243,11 @@ buildPythonPackage (
 
       build-system = [
         hatchling
+        packaging
+        pathspec
+        pluggy
+        tomlkit
+        trove-classifiers
       ];
 
       dependencies = [
@@ -239,7 +264,10 @@ buildPythonPackage (
         methodtools
         msgspec
         opentelemetry-api
+        packaging
+        pathspec
         pendulum
+        pluggy
         psutil
         pydantic
         pygtrie
@@ -249,6 +277,7 @@ buildPythonPackage (
         structlog
         tenacity
         types-requests
+        typing-extensions
       ];
     };
 
@@ -269,9 +298,11 @@ buildPythonPackage (
         sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
         sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
         sed -i -E 's/"GitPython==[^"]+"/"GitPython"/' pyproject.toml
-        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
-        sed -i -E 's/"smmap==[^"]+"/"smmap"/' pyproject.toml
         sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
+        sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
+        sed -i -E 's/"smmap==[^"]+"/"smmap"/' pyproject.toml
+        sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
+        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
 
         # Copy built UI assets
         cp -r ${airflowUi}/share/airflow/ui/dist src/airflow/ui/
@@ -283,8 +314,11 @@ buildPythonPackage (
         gitpython
         hatchling
         packaging
+        pathspec
+        pluggy
         smmap
         tomli
+        tomlkit
         trove-classifiers
       ];
 
@@ -361,7 +395,7 @@ buildPythonPackage (
   in
   {
     pname = "apache-airflow";
-    version = "3.3.1";
+    version = "3.3.2";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -370,7 +404,7 @@ buildPythonPackage (
       owner = "apache";
       repo = "airflow";
       tag = finalAttrs.version;
-      hash = "sha256-ezEeO14GdaD7ZAl5VCiiIqkyoccHQ76QrThA3NeGP78=";
+      hash = "sha256-iWr1LYq+lThZU7b7CmrIWFbg20bFy+SghrBpE6asgrg=";
     };
 
     pyproject = true;
@@ -379,8 +413,10 @@ buildPythonPackage (
       # relax dependencies
       sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
       sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-      sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
       sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
+      sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
+      sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
+      sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
     '';
 
     nativeBuildInputs = [ writableTmpDirAsHomeHook ];
@@ -394,6 +430,7 @@ buildPythonPackage (
       pluggy
       smmap
       tomli
+      tomlkit
       trove-classifiers
     ];
 
