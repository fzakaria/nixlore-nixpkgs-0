From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] plane: 1.3.1 -> 1.4.3
Date: Sat, 04 Jul 2026 13:21:24 +0000
Message-ID: <538373.patch.35116620c348@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/35116620c348eba5cd4c2c2c042366023de4e592
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.4.3 builds the frontend with pnpm 11 and no longer depends on pymongo.
Point the debug and error logs at LOG_DIR, and let scout-apm use wrapt 2.

Co-authored-by: Cursor <cursoragent@cursor.com>
---
 pkgs/by-name/pl/plane/package.nix             | 23 ++++++++++++-------
 .../python-modules/django-crum/default.nix    |  2 +-
 .../python-modules/jsonmodels/default.nix     |  2 +-
 .../python-modules/scout-apm/default.nix      |  5 +++-
 4 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pl/plane/package.nix b/pkgs/by-name/pl/plane/package.nix
index c3c4a714631b..d584a646f902 100644
--- a/pkgs/by-name/pl/plane/package.nix
+++ b/pkgs/by-name/pl/plane/package.nix
@@ -5,20 +5,20 @@
   fetchPnpmDeps,
   makeWrapper,
   nodejs_22,
-  pnpm,
+  pnpm_11,
   pnpmConfigHook,
   python3,
   nix-update-script,
 }:
 
 let
-  version = "1.3.1";
+  version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "makeplane";
     repo = "plane";
     tag = "v${version}";
-    hash = "sha256-EWd9bw0uHC0KEFwebRBJV1SNM2OHfuq90+QLSr2w3j0=";
+    hash = "sha256-ijq0dtHQJrmZNhzUBq4cIBG1k67WKKupy/m8t7Lqi/U=";
   };
 
   pythonEnv = python3.withPackages (
@@ -39,7 +39,6 @@ let
       # Database
       psycopg
       psycopg.optional-dependencies.c
-      pymongo
 
       # Cache / async
       redis
@@ -74,6 +73,7 @@ let
       python-dateutil
       pytz
       faker
+      requests
       zxcvbn
 
       # Packages added alongside this derivation
@@ -107,13 +107,14 @@ let
         src
         pnpmWorkspaces
         ;
-      fetcherVersion = 3;
-      hash = "sha256-BQNxYWnHlYwwS+JemJPFLLWAgSiEMZIBZ2LIrZjMy88=";
+      pnpm = pnpm_11;
+      fetcherVersion = 5;
+      hash = "sha256-XfV6zcLOnOY7r0ydu9ubB87lYJHjscgXh3R9JBSAcxA=";
     };
 
     nativeBuildInputs = [
       nodejs_22
-      pnpm
+      pnpm_11
       pnpmConfigHook
     ];
 
@@ -181,7 +182,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace plane/settings/production.py \
       --replace-fail \
         'LOG_DIR = os.path.join(BASE_DIR, "logs")' \
-        'LOG_DIR = os.environ.get("PLANE_LOG_DIR", "/var/log/plane")'
+        'LOG_DIR = os.environ.get("PLANE_LOG_DIR", "/var/log/plane")' \
+      --replace-fail \
+        'os.path.join(BASE_DIR, "logs", "plane-debug.log")' \
+        'os.path.join(LOG_DIR, "plane-debug.log")' \
+      --replace-fail \
+        'os.path.join(BASE_DIR, "logs", "plane-error.log")' \
+        'os.path.join(LOG_DIR, "plane-error.log")'
   '';
 
   installPhase = ''
diff --git a/pkgs/development/python-modules/django-crum/default.nix b/pkgs/development/python-modules/django-crum/default.nix
index 91caf319d6cc..6356289052d1 100644
--- a/pkgs/development/python-modules/django-crum/default.nix
+++ b/pkgs/development/python-modules/django-crum/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     description = "Current Authenticated User Middleware for Django";
     homepage = "https://github.com/ninemoreminutes/django-crum";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DannyDannyDanny ];
   };
 }
diff --git a/pkgs/development/python-modules/jsonmodels/default.nix b/pkgs/development/python-modules/jsonmodels/default.nix
index fe9a43316eac..6a1db0a7dea2 100644
--- a/pkgs/development/python-modules/jsonmodels/default.nix
+++ b/pkgs/development/python-modules/jsonmodels/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     description = "Makes it easier for you to deal with structures that are common for models";
     homepage = "https://github.com/jazzband/jsonmodels";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DannyDannyDanny ];
   };
 }
diff --git a/pkgs/development/python-modules/scout-apm/default.nix b/pkgs/development/python-modules/scout-apm/default.nix
index 47d81cbe64f5..68de3ba164c7 100644
--- a/pkgs/development/python-modules/scout-apm/default.nix
+++ b/pkgs/development/python-modules/scout-apm/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  # 3.5.3 caps wrapt at <2; nixpkgs ships 2.x and the decorator API still imports.
+  pythonRelaxDeps = [ "wrapt" ];
+
   dependencies = [
     asgiref
     certifi
@@ -40,6 +43,6 @@ buildPythonPackage rec {
     description = "Scout Application Performance Monitoring Agent";
     homepage = "https://github.com/scoutapp/scout_apm_python";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DannyDannyDanny ];
   };
 }
