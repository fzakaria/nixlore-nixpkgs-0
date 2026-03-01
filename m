From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nb: 7.25.0 -> 7.25.2
Date: Sun, 01 Mar 2026 10:32:00 +0000
Message-ID: <495482.patch.b509d6df99ae@nixpkgs.nixlore.dev>
In-Reply-To: <495482@nixpkgs.nixlore.dev>
References: <495482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495482/commits/b509d6df99aed23992b75210a31fdd1072b8a7ee
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
index 7729074ddf02..e319049499e3 100644
--- a/pkgs/by-name/nb/nb/package.nix
+++ b/pkgs/by-name/nb/nb/package.nix
@@ -1,23 +1,22 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   fetchFromGitHub,
   installShellFiles,
   testers,
   nix-update-script,
-  nb,
   bashInteractive,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nb";
-  version = "7.25.0";
+  version = "7.25.2";
 
   src = fetchFromGitHub {
     owner = "xwmx";
     repo = "nb";
-    rev = finalAttrs.version;
-    hash = "sha256-+QRKv+zKOz8qDD1Ecpavl0ybf4nIcy0flNLHhyR+fxA=";
+    tag = finalAttrs.version;
+    hash = "sha256-G/4BDOsrBqN92noEzDCG9lkZTblsz/HbYl0D+oyLEXc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -27,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/bin/
-    mv nb $out/bin/
+    runHook preInstall
+    install -Dm755 -t $out/bin nb
     runHook postInstall
   '';
 
@@ -38,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.version = testers.testVersion {
-      package = nb;
+      package = finalAttrs.finalPackage;
       # Setting EDITOR to avoid: "Command line text editor not found"
       command = "EDITOR=nano nb --version";
     };
@@ -81,7 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://xwmx.github.io/nb/";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.toonn ];
+    maintainers = with lib.maintainers; [
+      prince213
+      toonn
+    ];
     platforms = lib.platforms.all;
     mainProgram = "nb";
   };
