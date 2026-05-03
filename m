From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pamela: cleanup, fix darwin compat
Date: Sun, 03 May 2026 18:40:02 +0000
Message-ID: <516186.patch.3ee0f7be0c7d@nixpkgs.nixlore.dev>
In-Reply-To: <516186@nixpkgs.nixlore.dev>
References: <516186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516186/commits/3ee0f7be0c7d066e76a9dbbe4bf0ca87d1d68d16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pamela/default.nix         | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pamela/default.nix b/pkgs/development/python-modules/pamela/default.nix
index 328865d0836f..dc801c163d64 100644
--- a/pkgs/development/python-modules/pamela/default.nix
+++ b/pkgs/development/python-modules/pamela/default.nix
@@ -1,26 +1,39 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pkgs,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pamela";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-DqbiqZ3e2Md4OkoG8tMfW9ytiU15EB6PCTIuOHo0qs8=";
   };
 
-  postUnpack = ''
-    substituteInPlace $sourceRoot/pamela.py --replace \
-      'find_library("pam")' \
-      '"${lib.getLib pkgs.pam}/lib/libpam.so"'
+  postPatch = ''
+    substituteInPlace pamela.py \
+      --replace-fail \
+        'find_library("pam")' \
+        '"${lib.getLib pkgs.pam}/lib/libpam${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # No tests
   doCheck = false;
 
   meta = {
@@ -28,4 +41,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/minrk/pamela";
     license = lib.licenses.mit;
   };
-}
+})
