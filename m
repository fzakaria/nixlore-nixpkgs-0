From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] runtimeShellPackage: replace with bashNonInteractive
Date: Mon, 29 Dec 2025 01:18:59 +0000
Message-ID: <474932.patch.aa4a9bdccddb@nixpkgs.nixlore.dev>
In-Reply-To: <474932@nixpkgs.nixlore.dev>
References: <474932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474932/commits/aa4a9bdccddba4364e99cad77c6096cf4a57d407
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-utils/package.nix | 4 ++--
 pkgs/by-name/dh/dhcpcd/package.nix         | 7 +++----
 pkgs/by-name/ed/ed/package.nix             | 4 ++--
 pkgs/tools/compression/gzip/default.nix    | 4 ++--
 pkgs/tools/text/gawk/default.nix           | 4 ++--
 pkgs/tools/text/gnugrep/default.nix        | 4 ++--
 6 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index ea1c275bdeb3..43eb8bf704c1 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -3,7 +3,7 @@
   makeWrapper,
   gawk,
   perl,
-  runtimeShellPackage,
+  bashNonInteractive,
   stdenv,
   which,
   linuxHeaders ? stdenv.cc.libc.linuxHeaders,
@@ -49,7 +49,7 @@ python3Packages.buildPythonApplication {
 
   buildInputs = [
     perl
-    runtimeShellPackage
+    bashNonInteractive
   ];
 
   pythonPath = [
diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 4a9cd199ae05..806723a463b4 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -5,8 +5,7 @@
   pkg-config,
   udev,
   freebsd,
-  runtimeShellPackage,
-  runtimeShell,
+  bashNonInteractive,
   nixosTests,
   # Always tries to do dynamic linking for udev.
   withUdev ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
@@ -26,7 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    runtimeShellPackage # So patchShebangs finds a bash suitable for the installed scripts
+    bashNonInteractive # So patchShebangs finds a bash suitable for the installed scripts
   ]
   ++ lib.optionals withUdev [
     udev
@@ -37,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace hooks/dhcpcd-run-hooks.in --replace /bin/sh ${runtimeShell}
+    substituteInPlace hooks/dhcpcd-run-hooks.in --replace /bin/sh ${bashNonInteractive}
   '';
 
   configureFlags = [
diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
index 25db42bca9c7..d84a29a77c56 100644
--- a/pkgs/by-name/ed/ed/package.nix
+++ b/pkgs/by-name/ed/ed/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchurl,
   lzip,
-  runtimeShellPackage,
+  bashNonInteractive,
   stdenv,
   testers,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ lzip ];
 
-  buildInputs = [ runtimeShellPackage ];
+  buildInputs = [ bashNonInteractive ];
 
   configureFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 9d250c69fe6d..2fbc901361eb 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   makeShellWrapper,
   updateAutotoolsGnuConfigScriptsHook,
-  runtimeShellPackage,
+  bashNonInteractive,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateAutotoolsGnuConfigScriptsHook
     makeShellWrapper
   ];
-  buildInputs = [ runtimeShellPackage ];
+  buildInputs = [ bashNonInteractive ];
 
   makeFlags = [
     "SHELL=/bin/sh"
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 015b2409e115..4281bd74add8 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   removeReferencesTo,
-  runtimeShellPackage,
+  bashNonInteractive,
   texinfo,
   interactive ? false,
   readline,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     lib.optionals interactive [
-      runtimeShellPackage
+      bashNonInteractive
       readline
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index d22e3434d738..3b631693fc4b 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -7,7 +7,7 @@
   pcre2,
   libiconv,
   perl,
-  runtimeShellPackage,
+  bashNonInteractive,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     pcre2
     libiconv
   ]
-  ++ lib.optional (!stdenv.hostPlatform.isWindows) runtimeShellPackage;
+  ++ lib.optional (!stdenv.hostPlatform.isWindows) bashNonInteractive;
 
   # cygwin: FAIL: multibyte-white-space
   # freebsd: FAIL mb-non-UTF8-performance
