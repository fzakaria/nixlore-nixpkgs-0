From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfmm: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:45:52 +0000
Message-ID: <515197.patch.9207aad02d53@nixpkgs.nixlore.dev>
In-Reply-To: <515197@nixpkgs.nixlore.dev>
References: <515197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515197/commits/9207aad02d5324cc6764d38e266237e10cdddb22
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single-script package with one install step; wrapProgram with PATH
covers the runtime input list. fake.external (xmessage fallback when
zenity is unavailable) and execer directives have no runtime
equivalent and are dropped — the script's own conditional logic
handles the missing-xmessage case.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/pd/pdfmm/package.nix | 51 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 133a376b8762..ba4cd5d3fec9 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -1,18 +1,18 @@
 {
-  bash,
   coreutils,
   fetchFromGitHub,
   ghostscript,
-  locale,
-  zenity,
   gnused,
   lib,
-  resholve,
+  locale,
+  makeWrapper,
+  stdenvNoCC,
+  zenity,
 }:
 
-resholve.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "pdfmm";
-  version = "unstable-2019-01-24";
+  version = "0-unstable-2019-01-24";
 
   src = fetchFromGitHub {
     owner = "jpfleury";
@@ -21,33 +21,30 @@ resholve.mkDerivation {
     hash = "sha256-TOISD/2g7MwnLrtpMnfr2Ln0IiwlJVNavWl4eh/uwN0=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm 0755 pdfmm $out/bin/pdfmm
+
+    runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [
-      "bin/pdfmm"
-    ];
-    interpreter = "${bash}/bin/bash";
-    inputs = [
-      coreutils
-      ghostscript
-      locale
-      zenity
-      gnused
-    ];
-    fake = {
-      # only need xmessage if zenity is unavailable
-      external = [ "xmessage" ];
-    };
-    execer = [
-      "cannot:${zenity}/bin/zenity"
-    ];
-    keep."$toutLu" = true;
-  };
+  postFixup = ''
+    wrapProgram $out/bin/pdfmm \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          ghostscript
+          gnused
+          locale
+          zenity
+        ]
+      }
+  '';
 
   meta = {
     description = "Graphical assistant to reduce the size of a PDF file";
