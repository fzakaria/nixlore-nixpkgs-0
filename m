From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.cmudict: remove disabled
Date: Mon, 05 Jan 2026 05:39:07 +0000
Message-ID: <477045.patch.7540690ca71c@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/7540690ca71c1592d393315aa0375e2f93e07021
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index 54791fad377b..601b51676d2a 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   poetry-core,
   importlib-metadata,
   importlib-resources,
@@ -13,24 +12,19 @@ buildPythonPackage rec {
   version = "1.1.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-9sHLmi/+zvOHvxobk75sYckbxvQXFPGDw+tNWz4f9fY=";
   };
 
-  build-system = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     importlib-metadata
     importlib-resources
   ];
 
-  pythonImportsCheck = [
-    "cmudict"
-  ];
+  pythonImportsCheck = [ "cmudict" ];
 
   meta = {
     changelog = "https://github.com/prosegrinder/python-cmudict/blob/v${version}/CHANGELOG.md";
