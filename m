From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.md2pdf: use finalAttrs
Date: Sun, 22 Nov 2026 01:35:52 +0000
Message-ID: <591553.patch.f4bb860a44f6@nixpkgs.nixlore.dev>
In-Reply-To: <591553@nixpkgs.nixlore.dev>
References: <591553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591553/commits/f4bb860a44f67b29ae777cfd8a2643bf71426513
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/md2pdf/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/md2pdf/default.nix b/pkgs/development/python-modules/md2pdf/default.nix
index c88e63531596..dc83105beb02 100644
--- a/pkgs/development/python-modules/md2pdf/default.nix
+++ b/pkgs/development/python-modules/md2pdf/default.nix
@@ -16,7 +16,7 @@
   weasyprint,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "md2pdf";
   version = "5.0.0";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jmaupetit";
     repo = "md2pdf";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Q6RZ1eKKhraDJnOqRuK9fCSIIRxeFYZKecGx+ehbziU=";
   };
 
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   preCheck = ''
     export PATH="$out/bin:$PATH"
@@ -80,11 +80,11 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/jmaupetit/md2pdf/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/jmaupetit/md2pdf/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Markdown to PDF conversion tool";
     homepage = "https://github.com/jmaupetit/md2pdf";
     license = lib.licenses.mit;
     mainProgram = "md2pdf";
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
