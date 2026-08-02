From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.cython_0: fix version-related build error, cleanup
Date: Sun, 02 Aug 2026 21:35:26 +0000
Message-ID: <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582/commits/d837703765d57342d19ebf195df47ce6a980d8da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:

    Executing pythonMetadataCheckPhase
    The 'cython' derivation has version '0.29.37.1' but .dist-info/METADATA specifies version '0.29.37'.

The only upstream code is in `.github/workflows/`:
https://github.com/cython/cython/compare/0.29.37...0.29.37.1
But the `.1` cython upstream release is "broken" in this regard because it bumped
the version but didn't udpate that file.

Also use `finalAttrs` for better overridability.
---
 pkgs/development/python-modules/cython/0.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index 53d0847d1d90..547043168b75 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -32,9 +32,9 @@ let
     "overflow_check_longlong"
   ];
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cython";
-  version = "0.29.37.1";
+  version = "0.29.37";
   pyproject = true;
 
   # error: too few arguments to function '_PyLong_AsByteArray'
@@ -43,8 +43,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cython";
     repo = "cython";
-    tag = version;
-    hash = "sha256-XsEy2NrG7hq+VXRCRbD4BRaBieU6mVoE0GT52L3mMhs=";
+    tag = finalAttrs.version;
+    hash = "sha256-8LQsfN0LjWvBcRyFNR66jilijGGswgbjrZ9xnOQTjjk=";
   };
 
   nativeBuildInputs = [
@@ -98,9 +98,9 @@ buildPythonPackage rec {
   setupHook = ./setup-hook.sh;
 
   meta = {
-    changelog = "https://github.com/cython/cython/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/cython/cython/blob/${finalAttrs.version}/CHANGES.rst";
     description = "Optimising static compiler for both the Python programming language and the extended Cython programming language";
     homepage = "https://cython.org";
     license = lib.licenses.asl20;
   };
-}
+})
