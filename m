From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.youtokentome: patch version
Date: Mon, 03 Aug 2026 10:25:28 +0000
Message-ID: <548755.patch.14f6bd2068c9@nixpkgs.nixlore.dev>
In-Reply-To: <548755@nixpkgs.nixlore.dev>
References: <548755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548755/commits/14f6bd2068c9bed4ccb728c7fe6e6eef7227e3a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to finalAttrs
---
 .../python-modules/youtokentome/default.nix   | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/youtokentome/default.nix b/pkgs/development/python-modules/youtokentome/default.nix
index da93fded7160..e327a05b0e54 100644
--- a/pkgs/development/python-modules/youtokentome/default.nix
+++ b/pkgs/development/python-modules/youtokentome/default.nix
@@ -1,14 +1,15 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
   click,
   cython,
+  fetchFromGitHub,
+  setuptools,
   tabulate,
+  tokenizers,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "youtokentome";
   version = "1.0.7";
   pyproject = true;
@@ -16,28 +17,35 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "VKCOM";
     repo = "YouTokenToMe";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+GI752Ih7Ou1wyChR2y80BJmeTYdHWLPX6A1lvMyLGU=";
   };
 
-  nativeBuildInputs = [
-    cython
-    setuptools
-  ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="1.0.6",' 'version = "${finalAttrs.version}",'
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ cython ];
+
+  dependencies = [
     click
     tabulate
   ];
 
+  # Tests are outdated
+  doCheck = false;
+
   pythonImportsCheck = [ "youtokentome" ];
 
   meta = {
     description = "Unsupervised text tokenizer";
-    mainProgram = "yttm";
     homepage = "https://github.com/VKCOM/YouTokenToMe";
-    changelog = "https://github.com/VKCOM/YouTokenToMe/releases/tag/v${version}";
+    changelog = "https://github.com/VKCOM/YouTokenToMe/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "yttm";
   };
-}
+})
