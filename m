From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jishaku: 2.6.0 -> 2.6.3
Date: Thu, 22 Jan 2026 22:55:46 +0000
Message-ID: <482837.patch.0316b923056b@nixpkgs.nixlore.dev>
In-Reply-To: <482837@nixpkgs.nixlore.dev>
References: <482837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482837/commits/0316b923056be12d48b53c4baae3ad5c7953928b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jishaku/default.nix          | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index 3bb5b74c6b16..7349d531be2c 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -3,7 +3,6 @@
   bash,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   discordpy,
   click,
@@ -12,28 +11,20 @@
   tabulate,
   pytestCheckHook,
   pytest-asyncio,
-  youtube-dl,
+  typing-extensions,
 }:
 buildPythonPackage rec {
   pname = "jishaku";
-  version = "2.6.0";
+  version = "2.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Gorialis";
     repo = "jishaku";
     tag = version;
-    hash = "sha256-+J8Tr8jPN9K3eHLOuJTaP3We5A1kiyn9/yI1KChbuMY=";
+    hash = "sha256-8kSdzrut7LYjglpHc5dToOIQTrPsW4lVAeIWY4rzdmU=";
   };
 
-  patches = [
-    (fetchpatch {
-      # add entrypoint for install script
-      url = "https://github.com/Gorialis/jishaku/commit/b96cd55a1c2fd154c548f08019ccd6f7be9c7f90.patch";
-      hash = "sha256-laPoupwCC1Zthib8G+c1BXqTwZK0Z6up1DKVkhFicJ0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace jishaku/shell.py \
       --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
@@ -47,12 +38,12 @@ buildPythonPackage rec {
     braceexpand
     tabulate
     import-expression
+    typing-extensions
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
-    youtube-dl
   ];
 
   pythonImportsCheck = [
