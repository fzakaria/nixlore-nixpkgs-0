From: "tioan" <tioan@dunwyn.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gotenberg: 8.36.0 -> 8.40.0
Date: Fri, 13 Nov 2026 17:16:22 +0000
Message-ID: <587767.patch.f3f43df37490@nixpkgs.nixlore.dev>
In-Reply-To: <587767@nixpkgs.nixlore.dev>
References: <587767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587767/commits/f3f43df374904d007ee38b8170c32edc9a65f7fd
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotenberg 8.37.0 pins unoconverter v0.5.0, which already contains the
change from 5.patch and also drops the remaining LooseVersion call in
the listener, so the patch goes away. 8.37.0 requires Go 1.27, and no
longer exports telemetry to localhost when no OTEL_*_EXPORTER is set.

8.39.0 and 8.40.0 carry security fixes. 8.40.0 is the final release of
Gotenberg 8.

Also convert a document through LibreOffice in the NixOS test: it only
checked /health so far, which is how the plain unoconv regression went
unnoticed.

Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.37.0
Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.38.0
Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.38.1
Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.39.0
Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.40.0

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit cc0a23e4567a949f024d02e3cb79852059379f43)
---
 nixos/tests/gotenberg.nix             |  9 ++++++
 pkgs/by-name/go/gotenberg/5.patch     | 41 ---------------------------
 pkgs/by-name/go/gotenberg/package.nix | 20 +++++--------
 3 files changed, 16 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/go/gotenberg/5.patch

diff --git a/nixos/tests/gotenberg.nix b/nixos/tests/gotenberg.nix
index fc1cdc12bfd4..0c4278968407 100644
--- a/nixos/tests/gotenberg.nix
+++ b/nixos/tests/gotenberg.nix
@@ -22,5 +22,14 @@
 
     # Ensure healthcheck endpoint succeeds
     machine.succeed("curl http://localhost:3000/health")
+
+    # Convert a document through LibreOffice; updateIndexes=false makes
+    # Gotenberg pass a flag only its unoconv fork understands
+    machine.succeed("echo hello > /tmp/test.txt")
+    machine.succeed(
+        "curl -sf -F files=@/tmp/test.txt -F updateIndexes=false"
+        " -o /tmp/test.pdf http://localhost:3000/forms/libreoffice/convert"
+    )
+    machine.succeed("head -c 4 /tmp/test.pdf | grep -q '%PDF'")
   '';
 }
diff --git a/pkgs/by-name/go/gotenberg/5.patch b/pkgs/by-name/go/gotenberg/5.patch
deleted file mode 100644
index 8e6db3242adc..000000000000
--- a/pkgs/by-name/go/gotenberg/5.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 4d74bc8e315c92cd6b2d51b246e37ed07fb92f69 Mon Sep 17 00:00:00 2001
-From: Sandro <sandro.jaeckel@gmail.com>
-Date: Mon, 31 Aug 2026 01:20:37 +0200
-Subject: [PATCH] Remove compatibility fixes for very old LO/OO.
-
-Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
----
- unoconv | 8 ++------
- 1 file changed, 2 insertions(+), 6 deletions(-)
-
-diff --git a/unoconv b/unoconv
-index 40fb840..b95137a 100644
---- a/unoconv
-+++ b/unoconv
-@@ -16,7 +16,6 @@
- 
- from __future__ import print_function
- 
--from distutils.version import LooseVersion
- import getopt
- import glob
- import os
-@@ -873,10 +872,7 @@ class Convertor:
-             info(3, "Launching our own listener using %s." % office.binary)
-             try:
-                 product = self.svcmgr.createInstance("com.sun.star.configuration.ConfigurationProvider").createInstanceWithArguments("com.sun.star.configuration.ConfigurationAccess", UnoProps(nodepath="/org.openoffice.Setup/Product"))
--                if product.ooName not in ('LibreOffice', 'LOdev') or LooseVersion(product.ooSetupVersion) <= LooseVersion('3.3'):
--                    args = [office.binary, "-headless", "-invisible", "-nocrashreport", "-nodefault", "-nofirststartwizard", "-nologo", "-norestore", "-accept=%s" % op.connection]
--                else:
--                    args = [office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nofirststartwizard", "--nologo", "--norestore", "--accept=%s" % op.connection]
-+                args = [office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nofirststartwizard", "--nologo", "--norestore", "--accept=%s" % op.connection]
-                 if op.userProfile:
-                     args.append("-env:UserInstallation=file://" + realpath(op.userProfile))
-                 info(2, '%s listener arguments are %s.' % (product.ooName, args))
-@@ -1489,4 +1485,4 @@ if __name__ == '__main__':
-         main()
-     except KeyboardInterrupt:
-         die(6, 'Exiting on user request')
--    die(exitcode)
-\ No newline at end of file
-+    die(exitcode)
diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 4b047515d881..1e9e9ca1135f 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo126Module,
+  buildGo127Module,
   chromium,
   fetchFromGitHub,
   libreoffice,
@@ -25,21 +25,15 @@ let
 
   unoconverter = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "unoconverter";
-    version = "0.4.0";
+    version = "0.5.0";
 
     src = fetchFromGitHub {
       owner = "gotenberg";
       repo = "unoconverter";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-K3d/6jvj0Tt1e83hVTHZ0N7FzPgJsjxlUBS1nbp82zw=";
+      hash = "sha256-YxhZjsT/NkuzacQsWxLy5CkM2OMoBrLPR89Njy3Iexg=";
     };
 
-    patches = [
-      # Remove compatibility fixes for very old LO/OO
-      # https://github.com/gotenberg/unoconverter/pull/5
-      ./5.patch
-    ];
-
     postPatch = ''
       substituteInPlace unoconv \
         --replace-fail "#!/usr/bin/env python" "#!${libreoffice.unwrapped.python.interpreter}"
@@ -67,9 +61,9 @@ let
     };
   });
 in
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gotenberg";
-  version = "8.36.0";
+  version = "8.40.0";
 
   outputs = [
     "out"
@@ -80,10 +74,10 @@ buildGo126Module (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mIaTANaES3FilK5345FlaVBfwaPRmryV44AJkSgak4w=";
+    hash = "sha256-51ylEbKMcLiKP4xZGZ7Nnl9dKiH58VqEEbp7ieSEL58=";
   };
 
-  vendorHash = "sha256-sU1yquAP63+/q102b7PkBY5hr/xlCOjS/AYDF4lp8OY=";
+  vendorHash = "sha256-u31PCNvwFJagJWUZbaSVxHP4+K68jNMvW+hhAt9r0yQ=";
 
   postPatch = ''
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
