From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pins: add missing inputs
Date: Sun, 31 Aug 2025 15:34:55 +0000
Message-ID: <438949.patch.6f5de8114f81@nixpkgs.nixlore.dev>
In-Reply-To: <438949@nixpkgs.nixlore.dev>
References: <438949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438949/commits/6f5de8114f811e3e13f7a8e8ac44c93677bb457a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pins/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pins/default.nix b/pkgs/development/python-modules/pins/default.nix
index 1a2d5b2a05ff..58f27726b200 100644
--- a/pkgs/development/python-modules/pins/default.nix
+++ b/pkgs/development/python-modules/pins/default.nix
@@ -3,6 +3,7 @@
   adlfs,
   appdirs,
   buildPythonPackage,
+  databackend,
   fastparquet,
   fetchFromGitHub,
   fsspec,
@@ -21,8 +22,9 @@
   pyyaml,
   requests,
   s3fs,
-  setuptools,
   setuptools-scm,
+  setuptools,
+  typing-extensions,
   xxhash,
 }:
 
@@ -31,7 +33,7 @@ buildPythonPackage rec {
   version = "0.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "rstudio";
@@ -47,6 +49,7 @@ buildPythonPackage rec {
 
   dependencies = [
     appdirs
+    databackend
     fsspec
     humanize
     importlib-metadata
@@ -56,6 +59,7 @@ buildPythonPackage rec {
     pandas
     pyyaml
     requests
+    typing-extensions
     xxhash
   ];
 
