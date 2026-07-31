From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udiskie: 2.6.2 -> 2.7.0
Date: Fri, 31 Jul 2026 18:33:50 +0000
Message-ID: <547865.patch.583f68e3763e@nixpkgs.nixlore.dev>
In-Reply-To: <547865@nixpkgs.nixlore.dev>
References: <547865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547865/commits/583f68e3763e494a3d9d075e4bef08caff69da3d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coldfix/udiskie/compare/v2.6.2...v2.7.0

Changelog: https://github.com/coldfix/udiskie/blob/v2.7.0/CHANGES.rst
---
 pkgs/by-name/ud/udiskie/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 3927f5cd282a..548592463f5a 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -5,10 +5,12 @@
   gobject-introspection,
   gtk3,
   installShellFiles,
+  keyutils,
   libappindicator-gtk3,
   libnotify,
   librsvg,
   python3Packages,
+  stdenv,
   udisks,
   wrapGAppsHook3,
   testers,
@@ -17,7 +19,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "udiskie";
-  version = "2.6.2";
+  version = "2.7.0";
 
   pyproject = true;
 
@@ -25,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "coldfix";
     repo = "udiskie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8+Fo3rECMPq7FdmZgrnE0/dz15fuLjd7EDVwLZwfgn0=";
+    hash = "sha256-6vlh1Ggfk4Ehwcmqr0a1YtBjTfCqQqdctkXqdS1BSis=";
   };
 
   patches = [
@@ -34,6 +36,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace udiskie/locale.py --subst-var out
+
+    substituteInPlace udiskie/keyutils.py \
+      --replace-fail 'ctypes.util.find_library("keyutils")' '"${lib.getLib keyutils}/lib/libkeyutils${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
   nativeBuildInputs = [
@@ -59,7 +64,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     docopt
-    keyutils
     pygobject3
     pyyaml
   ];
