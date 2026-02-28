From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dissect-btrfs: 1.9 -> 1.10
Date: Sat, 28 Feb 2026 06:06:15 +0000
Message-ID: <495104.patch.c920f32ddf0c@nixpkgs.nixlore.dev>
In-Reply-To: <495104@nixpkgs.nixlore.dev>
References: <495104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495104/commits/c920f32ddf0c9b2be227e779e30eb86152e76d76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect.btrfs/compare/1.9...1.10

Changelog: https://github.com/fox-it/dissect.btrfs/releases/tag/1.10
---
 .../python-modules/dissect-btrfs/default.nix  | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-btrfs/default.nix b/pkgs/development/python-modules/dissect-btrfs/default.nix
index 0675a90cdb9e..a9b4d84a78ab 100644
--- a/pkgs/development/python-modules/dissect-btrfs/default.nix
+++ b/pkgs/development/python-modules/dissect-btrfs/default.nix
@@ -1,17 +1,16 @@
 {
   lib,
+  backports-zstd,
   buildPythonPackage,
   dissect-cstruct,
   dissect-util,
   fetchFromGitHub,
-  google-crc32c,
-  python-lzo,
+  pythonOlder,
   setuptools,
   setuptools-scm,
-  zstandard,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dissect-btrfs";
   version = "1.10";
   pyproject = true;
@@ -19,26 +18,24 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.btrfs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Uwv8XYSpPE+8MaACp2KrToZnREnKHeza/SD2Cnsp/iI=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dissect-cstruct
     dissect-util
   ];
 
   optional-dependencies = {
-    full = [
-      python-lzo
-      zstandard
+    full = lib.optionals (pythonOlder "3.14") [
+      backports-zstd
     ];
-    gcrc32 = [ google-crc32c ];
   };
 
   # Issue with the test file handling
@@ -49,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Dissect module implementing a parser for the BTRFS file system";
     homepage = "https://github.com/fox-it/dissect.btrfs";
-    changelog = "https://github.com/fox-it/dissect.btrfs/releases/tag/${src.tag}";
+    changelog = "https://github.com/fox-it/dissect.btrfs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
