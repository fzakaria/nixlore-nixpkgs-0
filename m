From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.colout: migrate to pyproject
Date: Sun, 30 Aug 2026 13:00:49 +0000
Message-ID: <558021.patch.d0198b26198c@nixpkgs.nixlore.dev>
In-Reply-To: <558021@nixpkgs.nixlore.dev>
References: <558021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558021/commits/d0198b26198c1e39df3557a361bf206a3f277c1f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/colout/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/colout/default.nix b/pkgs/development/python-modules/colout/default.nix
index 798a3f7ed5b0..07e044795392 100644
--- a/pkgs/development/python-modules/colout/default.nix
+++ b/pkgs/development/python-modules/colout/default.nix
@@ -3,6 +3,7 @@
   babel,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pygments,
   setuptools-scm,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "colout";
   version = "1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nojhan";
@@ -19,9 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-7Dtf87erBElqVgqRx8BYHYOWv1uI84JJ0LHrcneczCI=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     babel
     pygments
   ];
