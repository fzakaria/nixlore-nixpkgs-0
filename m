From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.devpi-*: updates & broken test
Date: Fri, 06 Nov 2026 17:30:01 +0000
Message-ID: <584100.patch.77b6581cb0f2@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100/commits/77b6581cb0f24d5824df1e06ca92ffda016627b2
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updates:
 - devpi-common: 4.1.1 -> 4.1.2
 - devpi-client: 7.2.1 -> 7.3.0
 - devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.1.1-unstable-2026-05-08
 - devpi-server: 6.20.3 -> 6.21.0
 - devpi-web: 5.1.1 -> 5.2.0

the individual pull requests #511639, #517910, #580591, #582981 partly
fail in CI, because then inter-depend on the updates of the others

removes no longer used `tomli` dependency

disables `test_markdown_description_with_content_type` test, because
it's broken upstream and `test_doczip_uploaded_hook` because it is
[unreliable](https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6703499877)
---
 pkgs/by-name/de/devpi-client/package.nix           |  4 ++--
 pkgs/by-name/de/devpi-server/unwrapped.nix         |  5 +++--
 .../python-modules/devpi-common/default.nix        |  4 ++--
 .../python-modules/devpi-ldap/default.nix          |  6 +++---
 .../python-modules/devpi-web/default.nix           | 14 ++++++++------
 5 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 2b4b2e052dbd..2683aa7313ca 100644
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
diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index 8034bed06763..e0e98e53d018 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -42,14 +42,14 @@
 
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
@@ -117,6 +117,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     "test_fetch_later_deleted" # incompatible with newer pytest
+    "test_doczip_uploaded_hook" # flaky test fails intermittently
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 25777bb64fe6..08e69bee227a 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -18,14 +18,14 @@
 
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
diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index b70a21907067..938d51bd59f5 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-ldap";
-  version = "2.1.1-unstable-2026-01-22";
+  version = "2.1.1-unstable-2026-05-08";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi-ldap";
-    rev = "5846e66a9206079c16321bd0f65c565ebe32be5f";
-    hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
+    rev = "542db8a84ca4ee066b47c5266595b7a33b0d8a05";
+    hash = "sha256-T1POtNownu2xlGFI0Jz/Ki19GmW1P7R75/8AM3br/kE=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
index a1b5d1f08b8c..989f812944fe 100644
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
@@ -71,10 +69,14 @@ buildPythonPackage (finalAttrs: {
     webtest
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # https://github.com/devpi/devpi/issues/1136
+    "test_markdown_description_with_content_type"
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/devpi/devpi/issues/1114
     "test_dont_index_deleted_mirror"
-  ];
+  ]);
 
   pythonImportsCheck = [ "devpi_web" ];
 
