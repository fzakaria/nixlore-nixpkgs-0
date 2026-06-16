From: "Johan Herland" <johan.herland@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 08:43:26 +0000
Message-ID: <532236.patch.c065263d5c55@nixpkgs.nixlore.dev>
In-Reply-To: <532236@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236/commits/c065263d5c55647adec52d9419dbc0cae4ba5dc6
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comet-ml/default.nix       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
index 0cc49b7171e4..63bd1bf22b8e 100644
--- a/pkgs/development/python-modules/comet-ml/default.nix
+++ b/pkgs/development/python-modules/comet-ml/default.nix
@@ -17,21 +17,24 @@
   setuptools,
   simplejson,
   urllib3,
+  versionCheckHook,
   wrapt,
   wurlitzer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "comet-ml";
-  version = "3.55.0";
+  version = "3.58.1";
+  pyproject = true;
+  __structuredAttrs = true;
 
+  # No GitHub repository
   src = fetchPypi {
     pname = "comet_ml";
-    inherit version;
-    hash = "sha256-bNfh6tVpsU2LrSLcAKy5lXLgd4lbo3/6dzzMB4+Eh08=";
+    inherit (finalAttrs) version;
+    hash = "sha256-6DHmsd7CcFd1QU06G09CVMeVuHGAtn8Rxsr1++epdeU=";
   };
 
-  pyproject = true;
   build-system = [
     setuptools
   ];
@@ -62,6 +65,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "comet_ml" ];
 
+  nativeCheckInputs = [
+    versionCheckHook
+    # Skip pytestCheckHook, as Python tests require a lot of additional dependencies to run.
+  ];
+
   meta = {
     description = "Platform designed to help machine learning teams track, compare, explain, and optimize their models";
     homepage = "https://www.comet.com/site/";
@@ -70,4 +78,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ jherland ];
     mainProgram = "comet";
   };
-}
+})
