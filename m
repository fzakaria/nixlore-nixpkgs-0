From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3,python2: partially apply hasSuffix
Date: Mon, 20 Jul 2026 14:35:21 +0000
Message-ID: <543869.patch.ac2d0c5710ce@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/ac2d0c5710ce4dc9889168214fdbed4011dbe1d4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/mk-python-derivation.nix | 4 +++-
 .../misc/resholve/python2/mk-python-derivation.nix           | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index bc44a7de7178..fdc896fa66ec 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -59,6 +59,8 @@ let
     in
     fixedWidthString len " " name;
 
+  hasZipSuffix = hasSuffix "zip";
+
   isPythonModule =
     drv:
     # all pythonModules have the pythonModule attribute
@@ -317,7 +319,7 @@ lib.extendMkDerivation {
       ++ optionals removeBinBytecode [
         pythonRemoveBinBytecodeHook
       ]
-      ++ optionals (hasSuffix "zip" (finalAttrs.src.name or "")) [
+      ++ optionals (attrs ? src.name && hasZipSuffix attrs.src.name) [
         unzip
       ]
       ++ optionals (format' == "setuptools") [
diff --git a/pkgs/development/misc/resholve/python2/mk-python-derivation.nix b/pkgs/development/misc/resholve/python2/mk-python-derivation.nix
index e6e660d704e5..c517b5393a24 100644
--- a/pkgs/development/misc/resholve/python2/mk-python-derivation.nix
+++ b/pkgs/development/misc/resholve/python2/mk-python-derivation.nix
@@ -27,6 +27,9 @@
   eggBuildHook,
   eggInstallHook,
 }:
+let
+  hasZipSuffix = lib.hasSuffix "zip";
+in
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
@@ -207,7 +210,7 @@ lib.extendMkDerivation {
       ++ lib.optionals removeBinBytecode [
         pythonRemoveBinBytecodeHook
       ]
-      ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
+      ++ lib.optionals (attrs ? src.name && hasZipSuffix attrs.src.name) [
         unzip
       ]
       ++ lib.optionals (format == "setuptools") [
