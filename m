From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wikipedia: 1.4.0 -> 1.5.0
Date: Sun, 25 Oct 2026 11:21:54 +0000
Message-ID: <578755.patch.73be701d2d7e@nixpkgs.nixlore.dev>
In-Reply-To: <578755@nixpkgs.nixlore.dev>
References: <578755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578755/commits/73be701d2d7e90f9a9eab882a6a1c87382464c44
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wikipedia/default.nix      | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/wikipedia/default.nix b/pkgs/development/python-modules/wikipedia/default.nix
index ecf7cbffd12f..1a557a8c1b4d 100644
--- a/pkgs/development/python-modules/wikipedia/default.nix
+++ b/pkgs/development/python-modules/wikipedia/default.nix
@@ -1,21 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   beautifulsoup4,
   requests,
-  unittestCheckHook,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "wikipedia";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-2w+tGCn91EGxhSMG6YVjmCBNwHhtKZbdLgyLuOJhM7I=";
+  src = fetchFromGitHub {
+    owner = "goldsmith";
+    repo = "wikipedia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/Wjg5TOdF9aHMq0QcyKWU0mxj5VlEgSRugYRiEmSByM=";
   };
 
   build-system = [ setuptools ];
@@ -25,12 +25,8 @@ buildPythonPackage (finalAttrs: {
     requests
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlags = [
-    "--start-directory=tests"
-    "--pattern=*test.py"
-  ];
+  # It requires Internet
+  doCheck = false;
 
   pythonImportsCheck = [ "wikipedia" ];
 
