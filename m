From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.8.2 -> 3.9.0
Date: Sat, 06 Sep 2025 02:31:16 +0000
Message-ID: <440570.patch.8f302ef01690@nixpkgs.nixlore.dev>
In-Reply-To: <440570@nixpkgs.nixlore.dev>
References: <440570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440570/commits/8f302ef016907a31201804a70869df9fe1da915f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.8.2...3.9.0

Changelog: https://github.com/Python-Markdown/markdown/blob/3.9.0/docs/changelog.md
---
 .../python-modules/markdown/default.nix        | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 39f3dda5f21e..18711d9c4dd7 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -1,10 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
-  importlib-metadata,
   pyyaml,
   setuptools,
   unittestCheckHook,
@@ -12,29 +9,18 @@
 
 buildPythonPackage rec {
   pname = "markdown";
-  version = "3.8.2";
+  version = "3.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = version;
-    hash = "sha256-L5OTjllMUrpsKZbK+EHcqlua/6I4onJvRC3povbHgfY=";
+    hash = "sha256-wrDS7ajP031YKejD9Y83xg5bMl8ihBMSVZGov+1Y7Kg=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/Python-Markdown/markdown/commit/23c301de28e12426408656efdfa153b11d4ff558.patch";
-      hash = "sha256-85HP97iL1umG60jwUgfnHvKHYmws5FSL0xfgZF95aiQ=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
-
   nativeCheckInputs = [
     unittestCheckHook
     pyyaml
