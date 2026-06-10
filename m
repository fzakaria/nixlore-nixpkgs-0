From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.g2pkk: migrate to pyproject
Date: Wed, 10 Jun 2026 14:23:34 +0000
Message-ID: <530384.patch.fe808bb787de@nixpkgs.nixlore.dev>
In-Reply-To: <530384@nixpkgs.nixlore.dev>
References: <530384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530384/commits/fe808bb787deab1610cdbcd02ef3774119602b3d
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/g2pkk/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/g2pkk/default.nix b/pkgs/development/python-modules/g2pkk/default.nix
index 062da14720dd..a8799b75e2ec 100644
--- a/pkgs/development/python-modules/g2pkk/default.nix
+++ b/pkgs/development/python-modules/g2pkk/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   jamo,
   nltk,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "g2pkk";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -18,7 +19,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YarV1Btn1x3Sm4Vw/JDSyJy3ZJMXAQHZJJJklSG0R+Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     jamo
     nltk
   ];
