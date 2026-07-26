From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.github3-py: 4.0.1 -> 4.0.1-unstable-2026-04-22
Date: Sun, 26 Jul 2026 14:22:57 +0000
Message-ID: <545970.patch.852256c7e2d9@nixpkgs.nixlore.dev>
In-Reply-To: <545970@nixpkgs.nixlore.dev>
References: <545970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545970/commits/852256c7e2d9dff4f5d6f90833f8a925e63f5f04
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/github3-py/default.nix     | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/github3-py/default.nix b/pkgs/development/python-modules/github3-py/default.nix
index 80fda5cc7ee1..ac00f0965b70 100644
--- a/pkgs/development/python-modules/github3-py/default.nix
+++ b/pkgs/development/python-modules/github3-py/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   requests,
   uritemplate,
   python-dateutil,
@@ -11,28 +11,20 @@
   betamax,
   betamax-matchers,
   hatchling,
-  fetchpatch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "github3-py";
-  version = "4.0.1";
+  version = "4.0.1-unstable-2026-04-22";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "github3.py";
-    inherit version;
-    hash = "sha256-MNVxB2dT78OJ7cf5qu8zik/LJLVNiWjV85sTQvRd3TY=";
+  src = fetchFromGitHub {
+    owner = "sigmavirus24";
+    repo = "github3.py";
+    rev = "9eeac0ddb241bf3099a6c904411e3aa23b62fd0d";
+    hash = "sha256-iaI9FqsPGM5R7JGoG+qRdQygMzbYUDX28j1S/IeLfrA=";
   };
 
-  patches = [
-    (fetchpatch {
-      # disable tests with "AttributeError: 'MockHTTPResponse' object has no attribute 'close'", due to betamax
-      url = "https://github.com/sigmavirus24/github3.py/commit/9d6124c09b0997b5e83579549bcf22b3e901d7e5.patch";
-      hash = "sha256-8Z4vN7iKl/sOcEJptsH5jsqijZgvL6jS7kymZ8+m6bY=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -55,8 +47,8 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github3py.readthedocs.org/en/master/";
     description = "Wrapper for the GitHub API written in python";
-    changelog = "https://github.com/sigmavirus24/github3.py/blob/${version}/docs/source/release-notes/${version}.rst";
+    changelog = "https://github.com/sigmavirus24/github3.py/blob/${finalAttrs.version}/docs/source/release-notes/${finalAttrs.version}.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ pSub ];
   };
-}
+})
