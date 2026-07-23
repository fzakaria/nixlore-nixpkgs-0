From: "FlyingStitchman" <stitchy@stitchy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeref: fix build
Date: Thu, 23 Jul 2026 01:16:12 +0000
Message-ID: <544739.patch.02dd461696cb@nixpkgs.nixlore.dev>
In-Reply-To: <544739@nixpkgs.nixlore.dev>
References: <544739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544739/commits/02dd461696cbddd1dfefc196ad6fb52b5b43e78b
X-GitHub-Login: FlyingStitchman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beeref fails to build on python 3.14 due to plump-py as a dependency
which fails tests on python3.14
---
 pkgs/by-name/be/beeref/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
index 65c96e43021e..b8b8583049bd 100644
--- a/pkgs/by-name/be/beeref/package.nix
+++ b/pkgs/by-name/be/beeref/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python3Packages,
+  python313Packages,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+python313Packages.buildPythonApplication (finalAttrs: {
   pname = "beeref";
   version = "0.3.3";
   pyproject = true;
@@ -17,9 +17,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-GtxiJKj3tlzI1kVXzJg0LNAUcodXSna17ZvAtsAEH4M=";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = [ python313Packages.setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with python313Packages; [
     exif
     lxml
     pyqt6
