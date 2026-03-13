From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nlpo3: modernize
Date: Fri, 13 Mar 2026 06:39:40 +0000
Message-ID: <499483.patch.755b030cd174@nixpkgs.nixlore.dev>
In-Reply-To: <499483@nixpkgs.nixlore.dev>
References: <499483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499483/commits/755b030cd174e281a5d2342a6464ac84afaac481
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nlpo3/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
index c0fc956df12f..ceb9baf65e28 100644
--- a/pkgs/development/python-modules/nlpo3/default.nix
+++ b/pkgs/development/python-modules/nlpo3/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonAtLeast,
   unittestCheckHook,
   rustPlatform,
   fetchFromGitHub,
@@ -13,7 +12,7 @@
   setuptools-rust,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nlpo3";
   version = "1.4.0-unstable-2024-11-11";
   pyproject = true;
@@ -30,10 +29,10 @@ buildPythonPackage rec {
       --replace-fail "data/test_dict.txt" "$src/nlpo3-python/tests/data/test_dict.txt"
   '';
 
-  sourceRoot = "${src.name}/nlpo3-python";
+  sourceRoot = "${finalAttrs.src.name}/nlpo3-python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src sourceRoot;
+    inherit (finalAttrs) src sourceRoot;
     hash = "sha256-S5nDOz/3ZenvMs8ruybEu5ULefeYGPIKO8kCW3dTa+E=";
   };
 
@@ -67,8 +66,8 @@ buildPythonPackage rec {
   meta = {
     description = "Thai Natural Language Processing library in Rust, with Python and Node bindings";
     homepage = "https://github.com/PyThaiNLP/nlpo3";
-    changelog = "https://github.com/PyThaiNLP/nlpo3/releases/tag/nlpo3-python-v${version}";
+    changelog = "https://github.com/PyThaiNLP/nlpo3/releases/tag/nlpo3-python-v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ vizid ];
   };
-}
+})
