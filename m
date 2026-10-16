From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/37] python3Packages.wikipedia-api: 0.9.0 -> 0.16.0
Date: Fri, 16 Oct 2026 21:02:03 +0000
Message-ID: <574983.patch.c0f9f8d7c1dc@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/c0f9f8d7c1dc3db9685414afc8de0ecdae825130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martin-majlis/Wikipedia-API/compare/v0.9.0...v0.16.0

Changelog: https://github.com/martin-majlis/Wikipedia-API/blob/v0.16.0/CHANGES.rst
---
 .../python-modules/wikipedia-api/default.nix  | 41 +++++++++++++++----
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wikipedia-api/default.nix b/pkgs/development/python-modules/wikipedia-api/default.nix
index bd3ec4f13d50..529a108ba776 100644
--- a/pkgs/development/python-modules/wikipedia-api/default.nix
+++ b/pkgs/development/python-modules/wikipedia-api/default.nix
@@ -1,29 +1,56 @@
 {
   lib,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
+  hatchling,
+  httpx,
+  pytest-asyncio,
+  pytest-recording,
   pytestCheckHook,
-  requests,
-  setuptools,
+  respx,
+  tenacity,
 }:
 
 buildPythonPackage rec {
   pname = "wikipedia-api";
-  version = "0.9.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martin-majlis";
     repo = "Wikipedia-API";
     tag = "v${version}";
-    hash = "sha256-kIZnKb0dzvXBgK1UNoG0gVIy5BvHnOjZbRo+xsLeQ/g=";
+    hash = "sha256-UpRC/Itt//lFhXXtxAlzpqKwj54TZ8MSNm6pYnpyzzU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
-  dependencies = [ requests ];
+  preConfigure = ''
+    make process-readme
+  '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    click
+    httpx
+    tenacity
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-recording
+    pytestCheckHook
+    respx
+  ];
+
+  disabledTests = [
+    # wikipediaapi.exceptions.wiki_connection_error.WikiConnectionError: https://en.wikipedia.org/w/api.php
+    "test_search_with_enum_parameters"
+    "test_search_with_mixed_parameters"
+    "test_search_with_string_parameters"
+  ];
 
   pythonImportsCheck = [ "wikipediaapi" ];
 
