From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cansina: modernize
Date: Sat, 14 Nov 2026 14:43:42 +0000
Message-ID: <588208.patch.e91dd9ad444f@nixpkgs.nixlore.dev>
In-Reply-To: <588208@nixpkgs.nixlore.dev>
References: <588208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588208/commits/e91dd9ad444f8d9e149f090ff1fa88be57884f70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cansina/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cansina/package.nix b/pkgs/by-name/ca/cansina/package.nix
index d2f61006db67..01173ba343c4 100644
--- a/pkgs/by-name/ca/cansina/package.nix
+++ b/pkgs/by-name/ca/cansina/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cansina";
   version = "0.9";
   pyproject = true;
@@ -16,18 +16,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-vDlYJSRBVFtEdE/1bN8PniFYkpggIKMcEakphHmaTos=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     asciitree
     requests
   ];
 
-  pythonImportsCheck = [
-    "cansina"
-  ];
+  pythonImportsCheck = [ "cansina" ];
 
   meta = {
     description = "Web Content Discovery Tool";
