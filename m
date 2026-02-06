From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.scspell: 2.3 -> 2.3.0-unstable-2025-04-06
Date: Fri, 06 Feb 2026 16:14:13 +0000
Message-ID: <487673.patch.11b9f64ea4af@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/11b9f64ea4af30c4415c675d8c03a27b7a4512e5
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with python314.
---
 .../python-modules/scspell/default.nix            | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
index 4d85c77e9a92..79483166de88 100644
--- a/pkgs/development/python-modules/scspell/default.nix
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -2,35 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyxdg,
   setuptools,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "scspell";
-  version = "2.3";
+  version = "2.3.0-unstable-2025-04-06";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "myint";
     repo = "scspell";
-    tag = "v${version}";
-    hash = "sha256-XiUdz+uHOJlqo+TWd1V/PvzkGJ2kPXzJJSe5Smfdgec=";
+    rev = "df550351f255c572c1a74852d233c83bbfbd49fb"; # Switch back to tag and remove preVersionCheck next release
+    hash = "sha256-mqU7Z6MluHTVYJ8fFbnN0OMWKjQFglD34YRnmJSE/jQ=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    pyxdg
-  ];
-
   nativeCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
 
+  preVersionCheck = "export version=2.3";
+
   pythonImportsCheck = [ "scspell" ];
 
   meta = {
