From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.faust-cchardet: use finalAttrs
Date: Sat, 24 Oct 2026 23:29:35 +0000
Message-ID: <578564.patch.d3cff8d6e424@nixpkgs.nixlore.dev>
In-Reply-To: <578564@nixpkgs.nixlore.dev>
References: <578564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578564/commits/d3cff8d6e424b273e3b114972cd4fd1e96e93683
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faust-cchardet/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/faust-cchardet/default.nix b/pkgs/development/python-modules/faust-cchardet/default.nix
index de45163f2e06..f71dac355827 100644
--- a/pkgs/development/python-modules/faust-cchardet/default.nix
+++ b/pkgs/development/python-modules/faust-cchardet/default.nix
@@ -8,7 +8,7 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "faust-cchardet";
   version = "3.2.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "faust-streaming";
     repo = "cChardet";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-jXMf553NsgXgjuvEMKEst8s8k6nE5868DvUPV3Udvvk=";
   };
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   postFixup = ''
     # fake cchardet distinfo, so packages that depend on cchardet
     # accept it as a drop-in replacement
-    ln -s $out/${python.sitePackages}/{faust_,}cchardet-${version}.dist-info
+    ln -s $out/${python.sitePackages}/{faust_,}cchardet-${finalAttrs.version}.dist-info
   '';
 
   pythonImportsCheck = [ "cchardet" ];
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    changelog = "https://github.com/faust-streaming/cChardet/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/faust-streaming/cChardet/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "High-speed universal character encoding detector";
     mainProgram = "cchardetect";
     homepage = "https://github.com/faust-streaming/cChardet";
@@ -46,4 +46,4 @@ buildPythonPackage rec {
       dotlambda
     ];
   };
-}
+})
