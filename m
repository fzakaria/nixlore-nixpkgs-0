From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pretix: 2026.8.0 -> 2026.9.0
Date: Thu, 29 Oct 2026 10:57:20 +0000
Message-ID: <580463.patch.85e051eb893e@nixpkgs.nixlore.dev>
In-Reply-To: <580463@nixpkgs.nixlore.dev>
References: <580463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580463/commits/85e051eb893ef0169e087f502aa3bbaf68148080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20261028-release-2026-8-1/
https://pretix.eu/about/en/blog/20261029-release-2026-9-0/
https://github.com/pretix/pretix/compare/v2026.8.0...v2026.9.0

Fixes: CVE-2026-101272, CVE-2026-101273, CVE-2026-101274
---
 pkgs/by-name/pr/pretix/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 75d78d10403a..315d15a14667 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -19,7 +19,6 @@ let
     packageOverrides = self: super: {
       chardet = super.chardet_5;
       django = super.django_5;
-      djangorestframework = super.djangorestframework_3_17;
       django-oauth-toolkit = super.django-oauth-toolkit_2;
 
       stripe = super.stripe.overridePythonAttrs rec {
@@ -42,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.8.0";
+  version = "2026.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6/9Q8IxLdKb7p3LJUe+blLhETE0tI7zLUFdgrphieGo=";
+    hash = "sha256-PnCZbfGjp9aRrRld68KSqhawys0mynrNRdjfQPJ+iZA=";
   };
 
   patches = [
@@ -63,9 +62,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   postPatch = ''
-    # unused
-    sed -i "/setuptools-rust/d" pyproject.toml
-
     # unbreak dependency relaxation
     substituteInPlace pyproject.toml \
       --replace-fail '"backend"' '"setuptools.build_meta"' \
@@ -79,7 +75,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-iHtQrZLqjz9RbcIAhFrY+mrIe5pqzE9vCOH0u7cC4MU=";
+    hash = "sha256-hh/VZCmM8PXsSnzueSaw4PcUrtSjMIQIqNhbl8tXbxQ=";
   };
 
   nativeBuildInputs = [
@@ -216,6 +212,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "pyjwt"
     "pypdf"
     "python-bidi"
+    "python-dateutil"
     "qrcode"
     "redis"
     "reportlab"
