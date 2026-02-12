From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pyecharts: 2.0.9 -> 2.1.0
Date: Thu, 12 Feb 2026 08:10:28 +0000
Message-ID: <489711.patch.84658f9c0fdd@nixpkgs.nixlore.dev>
In-Reply-To: <489711@nixpkgs.nixlore.dev>
References: <489711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489711/commits/84658f9c0fddcb7c9ad57f4ee95a3ae79262ab02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyecharts/pyecharts/releases/tag/v2.1.0
---
 .../python-modules/pyecharts/default.nix      | 39 ++++++++-----------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pyecharts/default.nix b/pkgs/development/python-modules/pyecharts/default.nix
index 38c61fe32499..8b5380381cc7 100644
--- a/pkgs/development/python-modules/pyecharts/default.nix
+++ b/pkgs/development/python-modules/pyecharts/default.nix
@@ -2,44 +2,35 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   jinja2,
-  prettytable,
-  simplejson,
-
-  # optional-dependencies
-  pillow,
-
-  # tests
   numpy,
   pandas,
+  pillow,
+  prettytable,
   pytestCheckHook,
+  pythonAtLeast,
   requests,
+  setuptools-scm,
+  setuptools,
+  simplejson,
 }:
 
-let
-  optional-dependencies = {
-    images = [ pillow ];
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "pyecharts";
-  version = "2.0.9";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyecharts";
     repo = "pyecharts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AMdPsTQsndc0fr4NF2AnJy98k4I2832/GNWeY4IWSRA=";
+    hash = "sha256-49ALxObzUuw3N81ZTgtQYtqTA1CTu7Qz9E6OkkJyEnc=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     jinja2
@@ -47,7 +38,9 @@ buildPythonPackage (finalAttrs: {
     simplejson
   ];
 
-  inherit optional-dependencies;
+  optional-dependencies = {
+    images = [ pillow ];
+  };
 
   nativeCheckInputs = [
     numpy
@@ -55,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     requests
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "pyecharts" ];
 
