From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor-utils: fix cross compilation
Date: Mon, 05 Jan 2026 03:59:25 +0000
Message-ID: <477031.patch.c5730e821bed@nixpkgs.nixlore.dev>
In-Reply-To: <477031@nixpkgs.nixlore.dev>
References: <477031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477031/commits/c5730e821bedb710368865433d071c1c51709139
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `patchShebangs` in `postPatch` is for tools that are invoked at
build-time. we don't want to patch the shebangs this early in the
derivation for anything that would later be installed, so scope it more
narrowly.

also be more hygienic with the shell-related `buildInputs`/`nativeBuildInputs`.
---
 pkgs/by-name/ap/apparmor-utils/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index 68959cdab171..c7f958887967 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -3,12 +3,11 @@
   makeWrapper,
   gawk,
   perl,
-  bash,
+  runtimeShellPackage,
   stdenv,
   which,
   linuxHeaders ? stdenv.cc.libc.linuxHeaders,
   python3Packages,
-  bashNonInteractive,
   buildPackages,
 
   # apparmor deps
@@ -23,7 +22,7 @@ python3Packages.buildPythonApplication {
   inherit (libapparmor) version src;
 
   postPatch = ''
-    patchShebangs .
+    patchShebangs common
     cd utils
 
     substituteInPlace aa-remove-unknown \
@@ -45,13 +44,12 @@ python3Packages.buildPythonApplication {
   nativeBuildInputs = [
     makeWrapper
     which
-    bashNonInteractive
     python3Packages.setuptools
   ];
 
   buildInputs = [
-    bash
     perl
+    runtimeShellPackage
   ];
 
   pythonPath = [
