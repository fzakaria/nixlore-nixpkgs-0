From: "Colin King" <colin@hakuj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shen-sbcl: 39.1 -> 39.2
Date: Sun, 14 Sep 2025 16:42:47 +0000
Message-ID: <442944.patch.a41037971484@nixpkgs.nixlore.dev>
In-Reply-To: <442944@nixpkgs.nixlore.dev>
References: <442944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442944/commits/a410379714840f3e586e0c5718542d3c5c0bb5e4
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates shen-sbcl to 39.2 and supports optionally {in,ex}cluding the
Shen standard library.
---
 pkgs/by-name/sh/shen-sbcl/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
index 281b43810ecb..4c472eec7239 100644
--- a/pkgs/by-name/sh/shen-sbcl/package.nix
+++ b/pkgs/by-name/sh/shen-sbcl/package.nix
@@ -3,14 +3,15 @@
   stdenvNoCC,
   fetchzip,
   sbcl,
+  installStandardLibrary ? true,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shen-sbcl";
-  version = "39.1";
+  version = "39.2";
 
   src = fetchzip {
     url = "https://www.shenlanguage.org/Download/S${finalAttrs.version}.zip";
-    hash = "sha256-reN9avgYGYCMiA5BeHLhRK51liKF2ctqIgxf+4IWjVY=";
+    hash = "sha256-V6op0G4aEdKifP6L0ho6cy1FPNax+0aE5ltWxT7Xniw=";
   };
 
   nativeBuildInputs = [ sbcl ];
@@ -32,6 +33,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postPatch = ''
+    # allow SBCL to define *release* global
+    substituteInPlace Primitives/globals.lsp \
+      --replace-fail '"2.0.0"' '(LISP-IMPLEMENTATION-VERSION)'
+
+    # remove interactive prompt during image creation
+    substituteInPlace install.lsp \
+      --replace-fail '(Y-OR-N-P "Load Shen Library? ")' '${
+        if installStandardLibrary then "T" else "NIL"
+      }'
+  '';
+
   meta = {
     homepage = "https://shenlanguage.org";
     description = "Port of Shen running on Steel Bank Common Lisp";
