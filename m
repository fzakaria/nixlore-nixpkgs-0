From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.hawkmoth: 0.21.0 -> 0.22.0
Date: Sun, 01 Feb 2026 07:41:17 +0000
Message-ID: <485860.patch.6d93ff1d2699@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/6d93ff1d26991c3b195a1155ec1ed1478b9f6b5f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes LLVM version pin added in
786c47896e030a060f58de4f969193a498bc6fcd.

https://github.com/jnikula/hawkmoth/releases/tag/v0.22.0
---
 .../python-modules/hawkmoth/default.nix         | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
index 03520ea155a6..ed1a0cc67f86 100644
--- a/pkgs/development/python-modules/hawkmoth/default.nix
+++ b/pkgs/development/python-modules/hawkmoth/default.nix
@@ -3,40 +3,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  llvmPackages_20,
   libclang,
   sphinx,
+  clang,
   pytestCheckHook,
   strictyaml,
 }:
-let
-  libclang_20 = libclang.override {
-    llvmPackages = llvmPackages_20;
-  };
 
-in
 buildPythonPackage rec {
   pname = "hawkmoth";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jnikula";
     repo = "hawkmoth";
     tag = "v${version}";
-    hash = "sha256-ePi7whsibStYwG75Eso7A0GkSbn8JesacaDU5IRF9iE=";
+    hash = "sha256-iFyTayPC4TWOfTZrfJJILJyi5BWrsVLwnSFnSeMpB2c=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
-    libclang_20
+    libclang
     sphinx
   ];
-  propagatedBuildInputs = [ llvmPackages_20.clang ];
+  propagatedBuildInputs = [ clang ];
 
   nativeCheckInputs = [
-    llvmPackages_20.clang
+    clang
     pytestCheckHook
     strictyaml
   ];
