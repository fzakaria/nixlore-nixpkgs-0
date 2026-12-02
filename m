From: "Ruslan Sayfutdinov" <ruslan@sayfutdinov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgt-calc: clean up dependencies and metadata
Date: Wed, 02 Dec 2026 15:54:02 +0000
Message-ID: <596682.patch.6a0c6c2348ea@nixpkgs.nixlore.dev>
In-Reply-To: <596682@nixpkgs.nixlore.dev>
References: <596682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596682/commits/6a0c6c2348eab0fc43a898c329cc7ad4e6e526ac
X-GitHub-Login: KapJI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgt-calc/package.nix | 29 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index c91bc3be3906..3cff0c7b5890 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  versionCheckHook,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cgt-calc";
@@ -15,27 +16,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Np7MirDbrUzfgIva+IP7WMyXrqfhU6gQWTrhYhA+xvo=";
   };
 
-  patches = [
-  ];
-
   build-system = with python3Packages; [
+    hatch-vcs
     hatchling
+    setuptools-scm
   ];
 
   dependencies = with python3Packages; [
     colorama
     defusedxml
-    hatch-vcs
-    iso4217parse
-    jinja2
     openpyxl
     pandas
     pdfplumber
     pyrate-limiter
     requests
-    setuptools-scm
     shtab
-    types-requests
     typst
     xlrd
     yfinance
@@ -44,13 +39,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "pandas"
     "shtab"
-    "yfinance"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
-    description = "UK capital gains tax calculator";
-    homepage = "https://github.com/cgt-calc/capital-gains-calculator";
-    license = lib.licenses.mit;
+    description = "Calculate UK capital gains tax from broker exports for your HMRC Self Assessment";
+    homepage = "https://cgt-calc.uk";
+    changelog = "https://github.com/cgt-calc/capital-gains-calculator/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      # The code
+      mit
+      # Bundled Noto Sans fonts
+      ofl
+      # HMRC reporting fund dates and 2015-2016 exchange rates;
+      # the 2002-2014 rates are OGL v2.0, which lib.licenses lacks
+      ogluk30
+    ];
     mainProgram = "cgt-calc";
     maintainers = with lib.maintainers; [ ambroisie ];
     platforms = lib.platforms.unix;
