From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xmlsec: cleanup
Date: Tue, 24 Mar 2026 23:40:42 +0000
Message-ID: <503195.patch.87972648f112@nixpkgs.nixlore.dev>
In-Reply-To: <503195@nixpkgs.nixlore.dev>
References: <503195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503195/commits/87972648f112d2dd3d5c10f2019a2dda9b859fcd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlsec/default.nix         | 55 ++++++++++++-------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index 40ad5d477d7f..805d457758ea 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -1,27 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  hypothesis,
+  fetchFromGitHub,
+
+  # build-system
+  pkgconfig,
+  setuptools-scm,
+
+  # nativeBuildInputs
+  pkg-config,
+  # pkgconfig,
+
+  # buildInputs
   libtool,
   libxml2,
   libxslt,
+  xmlsec,
+
+  # dependencies
   lxml,
-  pkg-config,
-  pkgconfig,
+
+  # tests
+  hypothesis,
   pytestCheckHook,
-  setuptools-scm,
-  xmlsec,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xmlsec";
   version = "1.3.17";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8/rJrmefZlhZJcwAxfaDmuNsHQMVdhlXHe4YrMBbnAE=";
+  src = fetchFromGitHub {
+    owner = "xmlsec";
+    repo = "python-xmlsec";
+    tag = finalAttrs.version;
+    hash = "sha256-p3V75DLUI2PKdharP3/0HrKOgma9Kh3lAOZLRAQjo80=";
   };
 
   postPatch = ''
@@ -29,25 +42,27 @@ buildPythonPackage rec {
       --replace-fail "setuptools==" "setuptools>="
   '';
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    pkgconfig
+    setuptools-scm
+  ];
 
   nativeBuildInputs = [
     pkg-config
-    pkgconfig
   ];
 
   buildInputs = [
-    xmlsec
-    libxslt
-    libxml2
     libtool
+    libxml2
+    libxslt
+    xmlsec
   ];
 
-  propagatedBuildInputs = [ lxml ];
+  dependencies = [ lxml ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     hypothesis
+    pytestCheckHook
   ];
 
   disabledTestPaths = [
@@ -59,9 +74,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for the XML Security Library";
-    homepage = "https://github.com/mehcode/python-xmlsec";
-    changelog = "https://github.com/xmlsec/python-xmlsec/releases/tag/${version}";
+    homepage = "https://github.com/xmlsec/python-xmlsec";
+    changelog = "https://github.com/xmlsec/python-xmlsec/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zhaofengli ];
   };
-}
+})
