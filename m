From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbconvert: 7.17.1 -> 7.18.0
Date: Thu, 10 Dec 2026 17:00:49 +0000
Message-ID: <600422.patch.e9f445b0c114@nixpkgs.nixlore.dev>
In-Reply-To: <600422@nixpkgs.nixlore.dev>
References: <600422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600422/commits/e9f445b0c11453a1dd153a1f037f5fb993694f3f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyter/nbconvert/blob/v7.18.0/CHANGELOG.md
---
 pkgs/development/python-modules/nbconvert/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 529fc3193fcd..18ebe02b35be 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   hatchling,
   beautifulsoup4,
-  bleach,
   defusedxml,
   jinja2,
   jupyter-core,
@@ -16,6 +15,7 @@
   pandocfilters,
   pygments,
   traitlets,
+  turbohtml,
   flaky,
   ipykernel,
   ipywidgets,
@@ -24,12 +24,12 @@
 
 buildPythonPackage rec {
   pname = "nbconvert";
-  version = "7.17.1";
+  version = "7.18.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NNDQp+c848urbFquj09Gh5coCwH9i9LKdG2oVp7d19I=";
+    hash = "sha256-90fcrKvpanPF7RGVF7s5P2a8UFV0yM0Q17vgPbGgz04=";
   };
 
   # Add $out/share/jupyter to the list of paths that are used to search for
@@ -44,7 +44,6 @@ buildPythonPackage rec {
 
   dependencies = [
     beautifulsoup4
-    bleach
     defusedxml
     jinja2
     jupyter-core
@@ -56,8 +55,8 @@ buildPythonPackage rec {
     pandocfilters
     pygments
     traitlets
-  ]
-  ++ bleach.optional-dependencies.css;
+    turbohtml
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
