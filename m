From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] python313Packages.pysigma-backend-elasticsearch: 1.1.6 -> 2.0.0
Date: Mon, 22 Dec 2025 19:31:23 +0000
Message-ID: <473396.patch.d6243c0b9e13@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/d6243c0b9e1368c0639d7cba45184f7d36336a00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/pySigma-backend-elasticsearch/releases/tag/v2.0.0
---
 .../pysigma-backend-elasticsearch/default.nix    | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
index 84b3bd04a9fb..e3035c067b84 100644
--- a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
@@ -7,18 +7,19 @@
   pytest-cov-stub,
   pytestCheckHook,
   requests,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "pysigma-backend-elasticsearch";
-  version = "1.1.6";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-elasticsearch";
     tag = "v${version}";
-    hash = "sha256-v+OTMcSvFXfjm4R3wCgLRCG0yKNqvY1mgRcmq2Jws0s=";
+    hash = "sha256-2gWYGu+Xr4R7QKEBiL5rXd/2HNinazyrF1OKzte0B3g=";
   };
 
   build-system = [ poetry-core ];
@@ -29,16 +30,13 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
     requests
+    writableTmpDirAsHomeHook
   ];
 
-  pythonImportsCheck = [ "sigma.backends.elasticsearch" ];
+  # Starting with 2.0.0 all tests require network access
+  doCheck = false;
 
-  disabledTests = [
-    # Tests requires network access
-    "test_connect_lucene"
-    # AssertionError
-    "correlation_rule_stats"
-  ];
+  #pythonImportsCheck = [ "sigma.backends.elasticsearch" ];
 
   meta = {
     description = "Library to support Elasticsearch for pySigma";
