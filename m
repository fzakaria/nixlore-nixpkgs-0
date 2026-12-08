From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: enable strictDeps, structuredAttrs, modernize
Date: Tue, 08 Dec 2026 11:32:51 +0000
Message-ID: <599201.patch.29dd791a99dd@nixpkgs.nixlore.dev>
In-Reply-To: <599201@nixpkgs.nixlore.dev>
References: <599201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599201/commits/29dd791a99dd6c26bc283f8017d7dbcab81bdbd1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpdf/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index b3877e9943c3..5e952ce9a83f 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -47,10 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    bash
+    bash # must be full interactive bash because bash completions are tested
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -62,7 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs qtest/bin/qtest-driver
     patchShebangs run-qtest
     # qtest needs to know where the source code is
-    substituteInPlace CMakeLists.txt --replace "run-qtest" "run-qtest --top $src --code $src --bin $out"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "run-qtest" "run-qtest --top $src --code $src --bin $out"
   '';
 
   doCheck = true;
@@ -79,6 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+
     inherit (python3.pkgs) pikepdf;
     inherit
       cups-filters
@@ -86,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://qpdf.sourceforge.io/";
     description = "C++ library and set of programs that inspect and manipulate the structure of PDF files";
@@ -95,5 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     changelog = "https://qpdf.readthedocs.io/en/${lib.versions.majorMinor finalAttrs.version}/release-notes.html";
     pkgConfigModules = [ "libqpdf" ];
+    cmakeConfigModules = [ "qpdf" ];
   };
 })
