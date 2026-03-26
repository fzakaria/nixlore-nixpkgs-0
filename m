From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.w3lib: 2.4.0 -> 2.4.1
Date: Thu, 26 Mar 2026 16:51:46 +0000
Message-ID: <503794.patch.ccd47f874dc5@nixpkgs.nixlore.dev>
In-Reply-To: <503794@nixpkgs.nixlore.dev>
References: <503794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503794/commits/ccd47f874dc51a7856f09befdcf4e0016a4cbc78
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scrapy/w3lib/compare/v2.4.0...v2.4.1

Changelog: https://github.com/scrapy/w3lib/blob/v2.4.1/NEWS
---
 pkgs/development/python-modules/w3lib/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
index 2849f5e1285c..f386a43ef40b 100644
--- a/pkgs/development/python-modules/w3lib/default.nix
+++ b/pkgs/development/python-modules/w3lib/default.nix
@@ -1,19 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "w3lib";
-  version = "2.4.0";
+  version = "2.4.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-4jOtIWSbadDgR6EPMBga6Wd1JKKfb3H288dY3AyNJkg=";
+  src = fetchFromGitHub {
+    owner = "scrapy";
+    repo = "w3lib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RcjsuzlHx3vp0tBucCQZQTVq9FsxSpY9iLwlvoo02cE=";
   };
 
   build-system = [ hatchling ];
@@ -25,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Library of web-related functions";
     homepage = "https://github.com/scrapy/w3lib";
-    changelog = "https://github.com/scrapy/w3lib/blob/${finalAttrs.version}/NEWS";
+    changelog = "https://github.com/scrapy/w3lib/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
