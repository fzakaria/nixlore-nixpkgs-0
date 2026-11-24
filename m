From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.paste: 3.10.1 -> 3.11.0
Date: Tue, 24 Nov 2026 07:07:48 +0000
Message-ID: <592453.patch.a292e2ae750f@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/a292e2ae750f7cc48ef547b43e67074292d9b652
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GHSA-vf89-fq68-57cx.

Diff: https://github.com/pasteorg/paste/compare/3.10.1...3.11.0

Changelog: https://github.com/pasteorg/paste/blob/3.11.0/docs/news.txt
---
 .../python-modules/paste/default.nix           | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
index 98ccf15cbd62..6a373193cb28 100644
--- a/pkgs/development/python-modules/paste/default.nix
+++ b/pkgs/development/python-modules/paste/default.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   pytestCheckHook,
   setuptools,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "paste";
-  version = "3.10.1";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pasteorg";
     repo = "paste";
     tag = version;
-    hash = "sha256-NY/h6hbpluEu1XAv3o4mqoG+l0LXfM1dw7+G0Rm1E4o=";
+    hash = "sha256-5eQU9pHazxKX9zMEd7oghKCke//uN4BVnmwYMR5lnSE=";
   };
 
   postPatch = ''
@@ -25,11 +24,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    setuptools
-    six
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   preCheck = ''
@@ -37,15 +31,11 @@ buildPythonPackage rec {
     touch tests/urlparser_data/secured.txt
   '';
 
-  disabledTests = [
-    # pkg_resources deprecation warning
-    "test_form"
-  ];
-
   pythonNamespaces = [ "paste" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    broken = lib.versionAtLeast setuptools.version "82"; # pkg_resources at runtime
     description = "Tools for using a Web Server Gateway Interface stack";
     homepage = "https://pythonpaste.readthedocs.io/";
     changelog = "https://github.com/pasteorg/paste/blob/${version}/docs/news.txt";
