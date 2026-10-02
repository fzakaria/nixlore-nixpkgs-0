From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qpdf: 12.3.2 -> 12.4.2
Date: Fri, 02 Oct 2026 17:40:23 +0000
Message-ID: <569525.patch.5349d954b290@nixpkgs.nixlore.dev>
In-Reply-To: <569525@nixpkgs.nixlore.dev>
References: <569525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569525/commits/5349d954b290adb99d1954e4f66eba38b15b243b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qpdf/qpdf/compare/v12.3.2...v12.4.2

Changelog: https://qpdf.readthedocs.io/en/12.4/release-notes.html
---
 pkgs/by-name/qp/qpdf/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index d24e78fb7e35..b3877e9943c3 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -6,6 +6,7 @@
   libjpeg,
   perl,
   zlib,
+  bash,
   ctestCheckHook,
 
   # for passthru.tests
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpdf";
-  version = "12.3.2";
+  version = "12.4.2";
 
   src = fetchFromGitHub {
     owner = "qpdf";
     repo = "qpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHc9v3VYrxbOhpsPbaaO7foumI2AdeFN9Z9Zbs4XtKg=";
+    hash = "sha256-57zplmLTWz+SRgIrE/rowQF+QppPyCYRTvLsXimpdWc=";
   };
 
   outputs = [
@@ -45,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
   ];
 
-  nativeCheckInputs = [ ctestCheckHook ];
+  nativeCheckInputs = [
+    bash
+    ctestCheckHook
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
