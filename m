From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python314Packages.summarytools: unbreak by adding missing jinja2 dependency
Date: Sat, 02 May 2026 12:14:46 +0000
Message-ID: <515858.patch.ec7ae13737a1@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/ec7ae13737a159419d27ca587e10c384868e384a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/summarytools/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/summarytools/default.nix b/pkgs/development/python-modules/summarytools/default.nix
index e2b15f3202a1..6d5325b72d82 100644
--- a/pkgs/development/python-modules/summarytools/default.nix
+++ b/pkgs/development/python-modules/summarytools/default.nix
@@ -4,18 +4,19 @@
   fetchPypi,
   setuptools,
   ipython,
+  jinja2,
   matplotlib,
   numpy,
   pandas,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "summarytools";
   version = "0.4.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-q5A2jayv9Mb3KKRNXRMydZbokLWdzC4JmsMijqp/0J0=";
   };
 
@@ -23,6 +24,7 @@ buildPythonPackage rec {
 
   dependencies = [
     ipython
+    jinja2
     matplotlib
     numpy
     pandas
@@ -33,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python port of the R summarytools package for summarizing dataframes";
     homepage = "https://github.com/6chaoran/jupyter-summarytools";
-    changelog = "https://github.com/6chaoran/jupyter-summarytools/releases/tag/v${version}";
+    changelog = "https://github.com/6chaoran/jupyter-summarytools/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
