From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgt-calc: 3.0.0 -> 4.0.0
Date: Tue, 17 Nov 2026 09:56:42 +0000
Message-ID: <589433.patch.4a81ce4ef8e4@nixpkgs.nixlore.dev>
In-Reply-To: <589433@nixpkgs.nixlore.dev>
References: <589433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589433/commits/4a81ce4ef8e42acb37c1b2d34253682a27544c9d
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cgt-calc/capital-gains-calculator/releases/tag/v4.0.0

Drop now-unused texlive dep and add typst.
---
 pkgs/by-name/cg/cgt-calc/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 4cb621c8c9f7..2eab1fe9424c 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -2,19 +2,17 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  withTeXLive ? true,
-  texliveSmall,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cgt-calc";
-  version = "3.0.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgt-calc";
     repo = "capital-gains-calculator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ApmMnNL5l5W4IA8lWqtcDJM78Zt2vvdXfKaaDZzC8GM=";
+    hash = "sha256-VqrdPvBaQb+C6FNu+RggjtrF6zieB/DL/4rm+O2UjoU=";
   };
 
   patches = [
@@ -27,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     colorama
     defusedxml
+    hatch-vcs
     iso4217parse
     jinja2
     openpyxl
@@ -34,8 +33,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pdfplumber
     pyrate-limiter
     requests
+    setuptools-scm
     shtab
     types-requests
+    typst
     xlrd
     yfinance
   ];
@@ -46,13 +47,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "yfinance"
   ];
 
-  makeWrapperArgs = lib.optionals withTeXLive [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.getBin texliveSmall}/bin"
-  ];
-
   meta = {
     description = "UK capital gains tax calculator";
     homepage = "https://github.com/cgt-calc/capital-gains-calculator";
