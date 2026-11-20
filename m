From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.pysigma: 1.5.0 -> 2.1.0
Date: Fri, 20 Nov 2026 13:52:04 +0000
Message-ID: <590869.patch.c4908ad46ae0@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/c4908ad46ae003dfe7da209a7d5f35ed2eea664f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v2.1.0
---
 .../python-modules/pysigma/default.nix        | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 7fd0a72ee7b6..05e97fdbd78b 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  diskcache-stubs,
-  diskcache,
+  diskcache-community,
   fetchFromGitHub,
   jinja2,
   jq,
   packaging,
+  google-re2,
   poetry-core,
   pyparsing,
   pytestCheckHook,
@@ -19,37 +19,31 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma";
-  version = "1.5.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7U8XoXejRV3gP31PuhlEEg03YlzRdHKkfkWkDm/zRd4=";
+    hash = "sha256-g3oUFDYMao9NIzPEvhvWM9sFirbiiHNX771QbFqthgw=";
   };
 
-  pythonRelaxDeps = [
-    "diskcache-stubs"
-    "jinja2"
-    "packaging"
-    "pyparsing"
-    "types-pyyaml"
-  ];
+  pythonRelaxDeps = [ "types-pyyaml" ];
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    diskcache
-    diskcache-stubs
+    diskcache-community
     jinja2
     jq
+    google-re2
     packaging
     pyparsing
     pyyaml
     requests
-    types-pyyaml
     typing-extensions
+    types-pyyaml
   ];
 
   nativeCheckInputs = [
