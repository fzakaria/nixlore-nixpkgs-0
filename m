From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.rasterio: 1.4.3 -> 1.4.4
Date: Tue, 18 Nov 2025 19:15:47 +0000
Message-ID: <462971.patch.d1d841bd5dc3@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971/commits/d1d841bd5dc352e2d7e8cd9849e4618905e054c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rasterio/rasterio/compare/1.4.3...1.4.4

Changelog: https://github.com/rasterio/rasterio/blob/1.4.4/CHANGES.txt
---
 pkgs/development/python-modules/rasterio/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index 53c1513e2c9d..7559ae2a821d 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -36,19 +36,19 @@
 
 buildPythonPackage rec {
   pname = "rasterio";
-  version = "1.4.3";
+  version = "1.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rasterio";
     repo = "rasterio";
     tag = version;
-    hash = "sha256-InejYBRa4i0E2GxEWbtBpaErtcoYrhtypAlRtMlUoDk=";
+    hash = "sha256-6y55JJ3R/JEEneM10UPHIDpSopaybY5XHJPiU+77ke4=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "cython~=3.0.2" cython
+      --replace-fail "cython~=3.1.0" cython
   '';
 
   build-system = [
@@ -58,6 +58,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "click"
+  ];
+
   dependencies = [
     affine
     attrs
