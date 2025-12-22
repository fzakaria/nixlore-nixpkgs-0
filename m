From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] python313Packages.pysigma-backend-opensearch: 1.0.4 -> 2.0.0
Date: Mon, 22 Dec 2025 19:31:24 +0000
Message-ID: <473396.patch.801840deed09@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/801840deed090b745dc040823ab616977beaf706
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/pySigma-backend-opensearch/releases/tag/v2.0.0
---
 .../pysigma-backend-opensearch/default.nix    | 21 +++++--------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
index 8c3d14bfb3ed..c84fd76e9847 100644
--- a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
@@ -5,21 +5,18 @@
   poetry-core,
   pysigma,
   pysigma-backend-elasticsearch,
-  pytest-cov-stub,
-  pytestCheckHook,
-  requests,
 }:
 
 buildPythonPackage rec {
   pname = "pysigma-backend-opensearch";
-  version = "1.0.4";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-opensearch";
     tag = "v${version}";
-    hash = "sha256-VKDyXTvh0T/MKqsZo9lAlHyfhtiXzP5P+d0DSiLqS1o=";
+    hash = "sha256-N1Gs/L2kCcKkhHYXCyfmentvl1RORUrWIEyxTEsvNKg=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
@@ -31,18 +28,10 @@ buildPythonPackage rec {
     pysigma-backend-elasticsearch
   ];
 
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-    requests
-  ];
-
-  pythonImportsCheck = [ "sigma.backends.opensearch" ];
+  # Starting with 2.0.0 all tests require network access
+  doCheck = false;
 
-  disabledTests = [
-    # Tests requires network access
-    "test_connect_lucene"
-  ];
+  #pythonImportsCheck = [ "sigma.backends.opensearch" ];
 
   meta = {
     description = "Library to support OpenSearch for pySigma";
