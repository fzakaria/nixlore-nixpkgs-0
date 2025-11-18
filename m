From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] Revert "python3Packages.pip: 25.0.1 -> 25.3"
Date: Tue, 18 Nov 2025 01:10:39 +0000
Message-ID: <462746.patch.f02c7304aa03@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/f02c7304aa03338a5c7cc62c41e93ddfe9f711f4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3f493a2b8dda0c9b564f96b5f7c4dc22c93c6d71.
---
 pkgs/development/python-modules/pip/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index f4c66ee881e3..dd789fdb9727 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -6,7 +6,8 @@
 
   # build-system
   installShellFiles,
-  flit-core,
+  wheel,
+  setuptools,
 
   # docs
   sphinx,
@@ -31,14 +32,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pip";
-    version = "25.3";
-    pyproject = true;
+    version = "25.0.1";
+    format = "pyproject";
 
     src = fetchFromGitHub {
       owner = "pypa";
       repo = "pip";
       tag = version;
-      hash = "sha256-aHV4j9OMLD6I6Fe6A04bE7xk6eS5CxeUEw4Psqj7xz0=";
+      hash = "sha256-V069rAL6U5KBnSc09LRCu0M7qQCH5NbMghVttlmIoRY=";
     };
 
     postPatch = ''
@@ -49,6 +50,8 @@ let
 
     nativeBuildInputs = [
       installShellFiles
+      setuptools
+      wheel
     ]
     ++ lib.optionals (pythonAtLeast "3.11") [
       # docs
@@ -57,8 +60,6 @@ let
       sphinx-issues
     ];
 
-    build-system = [ flit-core ];
-
     outputs = [
       "out"
     ]
