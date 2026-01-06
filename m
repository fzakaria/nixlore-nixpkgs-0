From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dtach: cleanup
Date: Tue, 06 Jan 2026 05:25:25 +0000
Message-ID: <477356.patch.0b269cec7ac5@nixpkgs.nixlore.dev>
In-Reply-To: <477356@nixpkgs.nixlore.dev>
References: <477356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477356/commits/0b269cec7ac5beca98c4ea96f42e2ff7b5f0a322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtach/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
index f531d7db170c..f5489619e645 100644
--- a/pkgs/by-name/dt/dtach/package.nix
+++ b/pkgs/by-name/dt/dtach/package.nix
@@ -1,10 +1,12 @@
 {
+  fetchFromGitHub,
   lib,
   stdenv,
-  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dtach";
   version = "0.9-unstable-2025-06-20";
 
@@ -23,10 +25,18 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  preVersionCheck = ''
+    version=${builtins.head (lib.splitString "-" finalAttrs.version)}
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
-    homepage = "https://dtach.sourceforge.net/";
+    homepage = "https://dtach.sourceforge.net";
     description = "Program that emulates the detach feature of screen";
-
     longDescription = ''
       dtach is a tiny program that emulates the detach feature of
       screen, allowing you to run a program in an environment that is
@@ -35,10 +45,9 @@ stdenv.mkDerivation {
       thus works best with programs that know how to redraw
       themselves.
     '';
-
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.jmbaur ];
     mainProgram = "dtach";
   };
-}
+})
