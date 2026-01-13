From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shot-scraper: 1.8 -> 1.9
Date: Tue, 13 Jan 2026 20:10:23 +0000
Message-ID: <479800.patch.e00c738186c0@nixpkgs.nixlore.dev>
In-Reply-To: <479800@nixpkgs.nixlore.dev>
References: <479800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479800/commits/e00c738186c0108f917e35092df3ab2b95b5504e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/simonw/shot-scraper/releases/tag/1.9
---
 pkgs/by-name/sh/shot-scraper/package.nix | 25 ++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sh/shot-scraper/package.nix b/pkgs/by-name/sh/shot-scraper/package.nix
index 5052334b68ed..d8be38b4bca6 100644
--- a/pkgs/by-name/sh/shot-scraper/package.nix
+++ b/pkgs/by-name/sh/shot-scraper/package.nix
@@ -4,21 +4,24 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "shot-scraper";
-  version = "1.8";
+  version = "1.9";
   pyproject = true;
 
-  disabled = python3.pkgs.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "shot-scraper";
-    tag = version;
-    hash = "sha256-CSV9HOqVMHI/L+jyMTdaDyc6ACyGIkG/mmcyRza6EjQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-HIiUZZz2/EqTdaCtiaqVaJfbRwkoYL8H6XHaIYP0R6M=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.18,<0.10.0" "uv_build"
+  '';
+
+  build-system = with python3.pkgs; [ uv-build ];
 
   dependencies = with python3.pkgs; [
     click
@@ -30,16 +33,14 @@ python3.pkgs.buildPythonApplication rec {
   # skip tests due to network access
   doCheck = false;
 
-  pythonImportsCheck = [
-    "shot_scraper"
-  ];
+  pythonImportsCheck = [ "shot_scraper" ];
 
   meta = {
     description = "Command-line utility for taking automated screenshots of websites";
     homepage = "https://github.com/simonw/shot-scraper";
-    changelog = "https://github.com/simonw/shot-scraper/releases/tag/${src.tag}";
+    changelog = "https://github.com/simonw/shot-scraper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ techknowlogick ];
     mainProgram = "shot-scraper";
   };
-}
+})
