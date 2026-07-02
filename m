From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] python3Packages.rpy2-rinterface: fix build
Date: Thu, 02 Jul 2026 11:07:15 +0000
Message-ID: <537770.patch.4fcfe8246e99@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/4fcfe8246e997fe17e11b6c2304e586b17e2af94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpy2-rinterface/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rpy2-rinterface/default.nix b/pkgs/development/python-modules/rpy2-rinterface/default.nix
index 726311ba8e3c..4ec273c8ea1f 100644
--- a/pkgs/development/python-modules/rpy2-rinterface/default.nix
+++ b/pkgs/development/python-modules/rpy2-rinterface/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchurl,
@@ -11,6 +10,7 @@
   zlib,
   zstd,
   icu,
+  libdeflate,
   pytestCheckHook,
   setuptools,
   cffi,
@@ -39,7 +39,8 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    substituteInPlace 'src/rpy2/rinterface_lib/embedded.py' --replace '@NIX_R_LIBS_SITE@' "$R_LIBS_SITE"
+    substituteInPlace 'src/rpy2/rinterface_lib/embedded.py' \
+      --replace-fail '@NIX_R_LIBS_SITE@' "$R_LIBS_SITE"
   '';
 
   buildInputs = [
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     zlib
     zstd
     icu
+    libdeflate
   ]
   ++ rWrapper.recommendedPackages;
 
@@ -55,11 +57,14 @@ buildPythonPackage rec {
     R # needed at setup time to detect R_HOME (alternatively set R_HOME explicitly)
   ];
 
-  propagatedBuildInputs = [
-    cffi
+  build-system = [
     setuptools
   ];
 
+  dependencies = [
+    cffi
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   # https://github.com/rpy2/rpy2/issues/1111
