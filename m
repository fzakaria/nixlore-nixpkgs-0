From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.devpi-*: updates & broken test
Date: Fri, 06 Nov 2026 17:30:01 +0000
Message-ID: <584100.patch.3d7bf7506020@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100/commits/3d7bf7506020a9c1770aa6aecb82a32dd81882f0
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes: #511639, #517910, #580591, #582981

updates:
 - devpi-common: 4.1.1 -> 4.1.2
 - devpi-client: 7.2.1 -> 7.3.0
 - devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.1.1-unstable-2026-05-08
 - devpi-server: 6.20.3 -> 6.21.0
 - devpi-web: 5.1.1 -> 5.2.0

the individual pull requests #511639, #517910, #580591 and #582981
partly fail in CI, because they interdepend on the updates of the others

removes no longer used `tomli` dependency and other dependencies that
were also dropped by upstream.

disables `test_markdown_description_with_content_type` test, because
it's broken upstream and `test_doczip_uploaded_hook` because it is
[unreliable](https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6703499877)

Incorporates changes requested by @sarahec via
https://github.com/NixOS/nixpkgs/pull/584100#pullrequestreview-6267496844
and later comments.

AI-usage: This is my own manual work, I did not use any type of AI for it.
---
 pkgs/by-name/de/devpi-client/package.nix      |  6 +++---
 pkgs/by-name/de/devpi-server/unwrapped.nix    | 20 ++++++++-----------
 .../python-modules/devpi-common/default.nix   |  6 ++----
 .../python-modules/devpi-ldap/default.nix     |  8 +++-----
 .../python-modules/devpi-web/default.nix      | 12 ++++++-----
 5 files changed, 23 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 2b4b2e052dbd..cc57149c755b 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "devpi-client";
-  version = "7.2.1";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "client-${finalAttrs.version}";
-    hash = "sha256-rAku3oHcmzFNA/MP/64382gCTgqopwjjy4S4HTEFZiY=";
+    hash = "sha256-7uYHkrACVRaSqhCflbN3TrGtAnw7ifdkiiLnuGd8bnw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
@@ -36,8 +36,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     devpi-common
     iniconfig
     pkginfo
-    pluggy
     platformdirs
+    pluggy
     requests
   ];
 
diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index 8034bed06763..273f4acf1451 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -15,6 +15,8 @@
   execnet,
   httpx,
   itsdangerous,
+  lazy,
+  legacy-cgi,
   packaging,
   packaging-legacy,
   passlib,
@@ -23,6 +25,7 @@
   py,
   pyramid,
   repoze-lru,
+  ruamel-yaml,
   strictyaml,
   waitress,
 
@@ -42,14 +45,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-server";
-  version = "6.20.3";
+  version = "6.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "server-${finalAttrs.version}";
-    hash = "sha256-6OoINJu8DoDCZzu/umdINH0UQXh19pQ2e6XQjJpdAYc=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   postPatch = ''
@@ -69,6 +72,8 @@ buildPythonPackage (finalAttrs: {
     execnet
     httpx
     itsdangerous
+    lazy
+    legacy-cgi
     packaging
     packaging-legacy
     passlib
@@ -77,6 +82,7 @@ buildPythonPackage (finalAttrs: {
     py
     pyramid
     repoze-lru
+    ruamel-yaml
     setuptools_80
     strictyaml
     waitress
@@ -109,16 +115,6 @@ buildPythonPackage (finalAttrs: {
     "./test_devpi_server"
   ];
 
-  disabledTestPaths = [
-    "test_devpi_server/test_nginx_replica.py"
-    "test_devpi_server/test_streaming_nginx.py"
-    "test_devpi_server/test_streaming_replica_nginx.py"
-  ];
-
-  disabledTests = [
-    "test_fetch_later_deleted" # incompatible with newer pytest
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "devpi_server" ];
diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 25777bb64fe6..ada44dba71c5 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -9,7 +9,6 @@
   # dependencies
   lazy,
   requests,
-  tomli,
 
   # tests
   packaging-legacy,
@@ -18,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-common";
-  version = "4.1.1";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "common-${finalAttrs.version}";
-    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   postPatch = ''
@@ -42,7 +41,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     lazy
     requests
-    tomli
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index b70a21907067..ce33fb20b6ac 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-ldap";
-  version = "2.1.1-unstable-2026-01-22";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi-ldap";
-    rev = "5846e66a9206079c16321bd0f65c565ebe32be5f";
-    hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
+    tag = finalAttrs.version;
+    hash = "sha256-N9N6ipG05mUBuIi89t41FDJIi7KQ9fUigU/XsAnI1Rs=";
   };
 
   postPatch = ''
@@ -56,8 +56,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "devpi_ldap" ];
 
-  passthru.skipBulkUpdate = true; # avoid reversion to previous stable version
-
   meta = {
     description = "LDAP authentication for devpi-server";
     homepage = "https://github.com/devpi/devpi-ldap";
diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
index a1b5d1f08b8c..d43249a9907c 100644
--- a/pkgs/development/python-modules/devpi-web/default.nix
+++ b/pkgs/development/python-modules/devpi-web/default.nix
@@ -17,7 +17,6 @@
   pyramid-chameleon,
   readme-renderer,
   setuptools,
-  tomli,
   whoosh,
 
   # tests
@@ -29,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-web";
-  version = "5.1.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "web-${finalAttrs.version}";
-    hash = "sha256-PEQZlQIM8WVmF8d3LBKoVrFoIwdf0FY85p4jpoPQyyg=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/web";
@@ -59,7 +58,6 @@ buildPythonPackage (finalAttrs: {
     pyramid
     pyramid-chameleon
     readme-renderer
-    tomli
     whoosh
   ]
   ++ readme-renderer.optional-dependencies.md;
@@ -71,7 +69,11 @@ buildPythonPackage (finalAttrs: {
     webtest
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # https://github.com/devpi/devpi/issues/1136
+    "test_markdown_description_with_content_type"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/devpi/devpi/issues/1114
     "test_dont_index_deleted_mirror"
   ];
