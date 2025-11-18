From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.pip: 25.0.1 -> 25.3
Date: Tue, 18 Nov 2025 01:10:37 +0000
Message-ID: <462746.patch.403bc4fa607b@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/403bc4fa607bdbfce5ba74b89682321d2f68342e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pip.pypa.io/en/stable/news/#v25-3
---
 pkgs/development/python-modules/pip/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index dd789fdb9727..f4c66ee881e3 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -6,8 +6,7 @@
 
   # build-system
   installShellFiles,
-  wheel,
-  setuptools,
+  flit-core,
 
   # docs
   sphinx,
@@ -32,14 +31,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pip";
-    version = "25.0.1";
-    format = "pyproject";
+    version = "25.3";
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pypa";
       repo = "pip";
       tag = version;
-      hash = "sha256-V069rAL6U5KBnSc09LRCu0M7qQCH5NbMghVttlmIoRY=";
+      hash = "sha256-aHV4j9OMLD6I6Fe6A04bE7xk6eS5CxeUEw4Psqj7xz0=";
     };
 
     postPatch = ''
@@ -50,8 +49,6 @@ let
 
     nativeBuildInputs = [
       installShellFiles
-      setuptools
-      wheel
     ]
     ++ lib.optionals (pythonAtLeast "3.11") [
       # docs
@@ -60,6 +57,8 @@ let
       sphinx-issues
     ];
 
+    build-system = [ flit-core ];
+
     outputs = [
       "out"
     ]
