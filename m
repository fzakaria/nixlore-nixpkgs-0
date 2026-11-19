From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mealie: 3.29.0 -> 3.31.0
Date: Thu, 19 Nov 2026 19:54:49 +0000
Message-ID: <590572.patch.9fa96a545772@nixpkgs.nixlore.dev>
In-Reply-To: <590572@nixpkgs.nixlore.dev>
References: <590572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590572/commits/9fa96a545772047bc8c975fa988e77d3fc4c5a42
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67da30c6dce01fd9bb24014d40298b958c2b063d)
---
 pkgs/by-name/me/mealie/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 9597d26dea0c..2570fc0bc5d0 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -9,7 +9,7 @@
   nix-update-script,
 
   # frontend
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   dart-sass,
@@ -19,14 +19,14 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 
-  version = "3.29.0";
+  version = "3.31.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-lp+lLv0D2K3v64tVudkleLBfazv2f2ylXyRQsh7OdMY=";
+    hash = "sha256-12/yaK3gZprx5/uXCf8BIMCNU7tg6ironjyH0ln6Cj4=";
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
@@ -49,8 +49,8 @@ let
       inherit pnpm;
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs.src.name}/frontend";
-      fetcherVersion = 4;
-      hash = "sha256-y5w6hI6T+QOxmy65rN44/0H18eqmoNXhUE1NL7NtpqY=";
+      fetcherVersion = 5;
+      hash = "sha256-9y9ZJOb+Rx2QPDHlbkVwLRC0b61n7zVvWiEGffLAFYk=";
     };
 
     env = {
@@ -107,17 +107,14 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
   dependencies =
     with pythonpkgs;
     [
-      aiofiles
       alembic
-      aniso8601
-      appdirs
       apprise
       authlib
       bcrypt
       beautifulsoup4
       extruct
       fastapi
-      freezegun
+      fpdf2
       html2text
       httpx
       httpx-curl-cffi
@@ -131,6 +128,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       paho-mqtt
       pillow
       pillow-heif
+      pint
       psycopg2 # pgsql optional-dependencies
       pydantic
       pydantic-settings
@@ -158,7 +156,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     rm -rf dev # Do not need dev scripts & code
 
     substituteInPlace pyproject.toml \
-     --replace-fail '"setuptools==84.0.0"' '"setuptools"'
+     --replace-fail '"setuptools==84.2.1"' '"setuptools"'
 
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
@@ -187,9 +185,10 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     '';
 
   nativeCheckInputs = with pythonpkgs; [
-    pytestCheckHook
-    pytest-asyncio
+    freezegun
     httpx2
+    pytest-asyncio
+    pytestCheckHook
   ];
 
   # Needed for tests
@@ -200,6 +199,10 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
   disabledTestPaths = [
     # requires unpackaged `pydantic2ts`
     "tests/unit_tests/test_code_generation.py"
+    # requires newer `uvicorn`
+    "tests/unit_tests/test_main.py"
+    # requires newer `fastapi`
+    "tests/integration_tests/test_route_permissions.py"
   ];
 
   passthru = {
