From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cgt-calc: 2.0.0 -> 3.0.0
Date: Mon, 02 Nov 2026 19:44:57 +0000
Message-ID: <582379.patch.d5a54bf48056@nixpkgs.nixlore.dev>
In-Reply-To: <582379@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379/commits/d5a54bf4805649c375860d48bb934b717c45e7eb
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cgt-calc/capital-gains-calculator/releases/tag/v3.0.0

Requires/supercedes https://github.com/NixOS/nixpkgs/pull/551922

Refs:
- https://github.com/NixOS/nixpkgs/pull/581986
- https://github.com/cgt-calc/capital-gains-calculator/issues/1336
- https://github.com/cgt-calc/capital-gains-calculator/pull/1337
---
 pkgs/by-name/cg/cgt-calc/package.nix | 34 +++++++++++++---------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 372ca021bb44..4cb621c8c9f7 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -1,51 +1,49 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
   withTeXLive ? true,
   texliveSmall,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cgt-calc";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgt-calc";
     repo = "capital-gains-calculator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KPzADW+n82X08IMfSIl5JyYPm8fxbbowud8sBdUxRgA=";
+    hash = "sha256-ApmMnNL5l5W4IA8lWqtcDJM78Zt2vvdXfKaaDZzC8GM=";
   };
 
   patches = [
-    (fetchpatch {
-      # https://github.com/cgt-calc/capital-gains-calculator/pull/781
-      name = "uv-build lt 0.12.patch";
-      url = "https://github.com/cgt-calc/capital-gains-calculator/commit/0222eafdcf1911f3e2fd781697dc53311f529f62.patch";
-      hash = "sha256-L8jgrdA9t3x8mdaLmAuW6vFhHCLGA+0gQ/8j9EcYKhE=";
-    })
-    (fetchpatch {
-      # https://github.com/cgt-calc/capital-gains-calculator/pull/830
-      name = "uv-build lt 0.13.patch";
-      url = "https://github.com/cgt-calc/capital-gains-calculator/commit/414a64592187d9b4e91e2684a812e4f997e8fdc6.patch";
-      hash = "sha256-BItoAiF+tWok50hw3cCmyTeZ+x/iGp3fXDIlrnhOQis=";
-    })
   ];
 
   build-system = with python3Packages; [
-    uv-build
+    hatchling
   ];
 
   dependencies = with python3Packages; [
+    colorama
     defusedxml
+    iso4217parse
     jinja2
+    openpyxl
     pandas
-    requests
+    pdfplumber
     pyrate-limiter
+    requests
+    shtab
     types-requests
+    xlrd
     yfinance
-    colorama
+  ];
+
+  pythonRelaxDeps = [
+    "pandas"
+    "shtab"
+    "yfinance"
   ];
 
   makeWrapperArgs = lib.optionals withTeXLive [
