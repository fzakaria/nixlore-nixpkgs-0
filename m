From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.petl: migrate to finalAttrs
Date: Tue, 04 Aug 2026 11:05:14 +0000
Message-ID: <549102.patch.2091b0b75c3d@nixpkgs.nixlore.dev>
In-Reply-To: <549102@nixpkgs.nixlore.dev>
References: <549102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549102/commits/2091b0b75c3d760181651af042e38bbceb0e994b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index fe4e6636551d..8e081ef6d524 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -7,7 +7,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "petl";
   version = "1.7.22";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "petl-developers";
     repo = "petl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-oFBJk0wrqRKyTXx9JCn4Ipafeey4ybUqaC5DPimmET0=";
   };
 
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/petl-developers/petl";
-    changelog = "https://github.com/petl-developers/petl/releases/tag/${src.tag}";
+    changelog = "https://github.com/petl-developers/petl/releases/tag/${finalAttrs.src.tag}";
     description = "Python package for extracting, transforming and loading tables of data";
     license = lib.licenses.mit;
     mainProgram = "petl";
@@ -42,4 +42,4 @@ buildPythonPackage rec {
       alapshin
     ];
   };
-}
+})
