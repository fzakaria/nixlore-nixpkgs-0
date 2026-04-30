From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf2odt: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 22:31:20 +0000
Message-ID: <515215.patch.a7f2e3f2d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <515215@nixpkgs.nixlore.dev>
References: <515215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515215/commits/a7f2e3f2d6aa4b9490ca43dc42916eee269e34b9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The pdf2ods
symlink remains; the upstream script picks output format from the
output file's extension, so the help-text `basename "$0"` showing
`.pdf2odt-wrapped` is purely cosmetic.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/pd/pdf2odt/package.nix | 49 ++++++++++++++---------------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/pd/pdf2odt/package.nix b/pkgs/by-name/pd/pdf2odt/package.nix
index 17420c45a8fa..ace4f6c7856b 100644
--- a/pkgs/by-name/pd/pdf2odt/package.nix
+++ b/pkgs/by-name/pd/pdf2odt/package.nix
@@ -1,20 +1,20 @@
 {
-  lib,
-  resholve,
-  fetchFromGitHub,
   bc,
   coreutils,
+  fetchFromGitHub,
   file,
+  findutils,
   gawk,
   ghostscript,
   gnused,
   imagemagick,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
   zip,
-  runtimeShell,
-  findutils,
 }:
 
-resholve.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "pdf2odt";
   version = "20220827";
 
@@ -25,6 +25,8 @@ resholve.mkDerivation {
     hash = "sha256-995iF5Z1V4QEXeXUB8irG451TXpQBHZThJcEfHwfRtE=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
     runHook preInstall
 
@@ -36,25 +38,22 @@ resholve.mkDerivation {
     runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [ "bin/pdf2odt" ];
-    interpreter = runtimeShell;
-    inputs = [
-      bc
-      coreutils
-      file
-      findutils
-      gawk
-      ghostscript
-      gnused
-      imagemagick
-      zip
-    ];
-    execer = [
-      # zip can exec; confirmed 2 invocations in pdf2odt don't
-      "cannot:${zip}/bin/zip"
-    ];
-  };
+  postFixup = ''
+    wrapProgram $out/bin/pdf2odt \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bc
+          coreutils
+          file
+          findutils
+          gawk
+          ghostscript
+          gnused
+          imagemagick
+          zip
+        ]
+      }
+  '';
 
   meta = {
     description = "PDF to ODT/ODS format converter";
