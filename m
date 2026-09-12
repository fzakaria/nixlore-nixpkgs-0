From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] invoice2data: 0.4.4 -> 1.0.1
Date: Sat, 12 Sep 2026 20:19:13 +0000
Message-ID: <562681.patch.87465f9ec3ce@nixpkgs.nixlore.dev>
In-Reply-To: <562681@nixpkgs.nixlore.dev>
References: <562681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562681/commits/87465f9ec3ce17b8d4b839160f0d3a4702d1925b
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/invoice-x/invoice2data/compare/v0.4.4...v1.0.1
---
 pkgs/by-name/in/invoice2data/package.nix | 27 +++++++++---------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/in/invoice2data/package.nix b/pkgs/by-name/in/invoice2data/package.nix
index deacea072723..860ec7f9b44e 100644
--- a/pkgs/by-name/in/invoice2data/package.nix
+++ b/pkgs/by-name/in/invoice2data/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   ghostscript,
   imagemagick,
   poppler-utils,
@@ -11,36 +10,30 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "invoice2data";
-  version = "0.4.4";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "invoice-x";
     repo = "invoice2data";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pAvkp8xkHYi/7ymbxaT7/Jhu44j2P8emm8GyXC6IBnI=";
+    hash = "sha256-tbPl23r8j+LdlzOvP37D9SBAdeFVTx1+rAflSo+XqRM=";
   };
 
-  patches = [
-    # https://github.com/invoice-x/invoice2data/pull/522
-    (fetchpatch {
-      name = "clean-up-build-dependencies.patch";
-      url = "https://github.com/invoice-x/invoice2data/commit/ccea3857c7c8295ca51dc24de6cde78774ea7e64.patch";
-      hash = "sha256-BhqPW4hWG/EaR3qBv5a68dcvIMrCCT74GdDHr0Mss5Q=";
-    })
-  ];
-
   build-system = with python3.pkgs; [
     setuptools
-    setuptools-git
+    mypy
+    ast-serialize
+    click
+    pyyaml
+    regex
   ];
 
   dependencies = with python3.pkgs; [
-    dateparser
-    pdfminer-six
-    pillow
+    click
+    python-dateutil
     pyyaml
-    setuptools # pkg_resources is imported during runtime
+    regex
   ];
 
   makeWrapperArgs = [
