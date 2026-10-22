From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.rmlint: fix build
Date: Thu, 22 Oct 2026 00:07:17 +0000
Message-ID: <577125.patch.4ba60e990ce2@nixpkgs.nixlore.dev>
In-Reply-To: <577125@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125/commits/4ba60e990ce2d925477d2b83b2ba1767a71c916f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/rm/rmlint/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index a10aa1d3d73b..2573e7a7bc86 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   pango,
   pkg-config,
-  python3,
+  python3Packages,
   scons,
   util-linux,
   wrapGAppsHook3,
@@ -38,16 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    python3.pkgs.sphinx
+    python3Packages.sphinx
     scons
   ]
   ++ lib.optionals withGui [
     makeWrapper
     wrapGAppsHook3
     gobject-introspection
-    python3.pkgs.build
-    python3.pkgs.installer
-    python3.pkgs.setuptools
+    python3Packages.build
+    python3Packages.installer
+    python3Packages.setuptools
   ];
 
   buildInputs = [
@@ -59,10 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     gtksourceview4
     pango
-    python3
-    python3.pkgs.pygobject3
-    python3.pkgs.colorlog
-    python3.pkgs.parsedatetime
+    python3Packages.pygobject3
+    python3Packages.colorlog
+    python3Packages.parsedatetime
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
     elfutils
@@ -80,10 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       --prefix PATH : "$out/bin"
       --prefix PYTHONPATH : "$(toPythonPath $out)"
-      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.pygobject3})"
-      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.pycairo})"
-      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.colorlog})"
-      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.parsedatetime})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3Packages.pygobject3})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3Packages.pycairo})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3Packages.colorlog})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3Packages.parsedatetime})"
     )
   '';
 
