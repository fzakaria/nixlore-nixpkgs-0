From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.libbs: fix dependencies
Date: Sun, 05 Apr 2026 23:43:24 +0000
Message-ID: <507105.patch.8a566cb9b576@nixpkgs.nixlore.dev>
In-Reply-To: <507105@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105/commits/8a566cb9b57663630c628cc8a21b8fd282eb1387
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is still broken but now has dependencies it needs
---
 .../development/python-modules/libbs/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
index cf4a3b03e00b..dc7b832bb670 100644
--- a/pkgs/development/python-modules/libbs/default.nix
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -3,15 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   filelock,
-  ghidra-bridge,
-  jfx-bridge,
   networkx,
   platformdirs,
   ply,
   prompt-toolkit,
   psutil,
   pycparser,
-  pyhidra,
+  pyghidra,
   pytestCheckHook,
   setuptools,
   toml,
@@ -28,7 +26,7 @@ let
     hash = "sha256-P7+BTJgdC9W8cC/7xQduFYllF+0ds1dSlm59/BFvZ2g=";
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "libbs";
   version = "3.3.0";
   pyproject = true;
@@ -36,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "libbs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Xe47JZPkbROHFlqc2o/htqvZWjknsv5KekJBqXA44O4=";
   };
 
@@ -44,15 +42,13 @@ buildPythonPackage rec {
 
   dependencies = [
     filelock
-    ghidra-bridge
-    jfx-bridge
     networkx
     platformdirs
     ply
     prompt-toolkit
     psutil
     pycparser
-    pyhidra
+    pyghidra
     toml
     tqdm
   ];
@@ -81,8 +77,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";
     homepage = "https://github.com/binsync/libbs";
-    changelog = "https://github.com/binsync/libbs/releases/tag/${src.tag}";
+    changelog = "https://github.com/binsync/libbs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
-}
+})
