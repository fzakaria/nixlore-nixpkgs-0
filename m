From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sphinxcontrib-images: 0.9.4 -> 1.0.1
Date: Sat, 23 Aug 2025 01:47:30 +0000
Message-ID: <436042.patch.2841c91af609@nixpkgs.nixlore.dev>
In-Reply-To: <436042@nixpkgs.nixlore.dev>
References: <436042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436042/commits/2841c91af6093ee930c2c2b69bc5497f2b04508e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to github because the project doesn't upload sdist to pypi
anymore.
---
 .../sphinxcontrib-images/default.nix               | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-images/default.nix b/pkgs/development/python-modules/sphinxcontrib-images/default.nix
index d4c230949184..da2a701551dc 100644
--- a/pkgs/development/python-modules/sphinxcontrib-images/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-images/default.nix
@@ -1,26 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
-  wheel,
   requests,
   sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-images";
-  version = "0.9.4";
+  version = "1.0.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9sI30EMHk+ZdkdvdsTsfsmos+DgECp3utSESlp+8Sks=";
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "images";
+    tag = version;
+    hash = "sha256-olkczYxvdUgLZXmvA0SUXL2q+NL4tvUfRWBG7S05dQU=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
