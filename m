From: "Vincent Zimmer" <vzimmer@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apparmor-init: install aa-remove-unknown
Date: Wed, 09 Dec 2026 22:20:59 +0000
Message-ID: <600054.patch.7fb58fa29330@nixpkgs.nixlore.dev>
In-Reply-To: <600054@nixpkgs.nixlore.dev>
References: <600054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600054/commits/7fb58fa293302082b9f58bf3ddee4031c5b143f4
X-GitHub-Login: vincent-j-zimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aa-remove-unknown is a shell script that only sources rc.apparmor.functions
from apparmor-init. Install it here so that reloading apparmor.service does
not need the Python-based apparmor-utils. apparmor-utils keeps the command
as a symlink.
---
 pkgs/by-name/ap/apparmor-init/package.nix  | 14 ++++++++++++++
 pkgs/by-name/ap/apparmor-utils/package.nix |  7 ++-----
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-init/package.nix b/pkgs/by-name/ap/apparmor-init/package.nix
index 0e95a3f13b47..7242a2a54e15 100644
--- a/pkgs/by-name/ap/apparmor-init/package.nix
+++ b/pkgs/by-name/ap/apparmor-init/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   which,
+  makeWrapper,
   replaceVars,
   perl,
   buildPackages,
@@ -13,6 +14,7 @@
   apparmor-parser,
 
   # runtime deps
+  gawk,
   gnused,
   gnugrep,
   systemd,
@@ -55,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     which
     perl
+    makeWrapper
   ];
 
   buildInputs = [
@@ -85,6 +88,17 @@ stdenv.mkDerivation (finalAttrs: {
     "install-systemd"
   ];
 
+  # aa-remove-unknown lives in utils/, but it is a shell script that only needs
+  # rc.apparmor.functions from here. Installing it here lets the NixOS module
+  # reload apparmor.service without the Python-based apparmor-utils.
+  postInstall = ''
+    install -Dm755 ../utils/aa-remove-unknown $out/bin/aa-remove-unknown
+    substituteInPlace $out/bin/aa-remove-unknown \
+      --replace-fail "/lib/apparmor/rc.apparmor.functions" "$out/lib/apparmor/rc.apparmor.functions"
+    wrapProgram $out/bin/aa-remove-unknown \
+      --prefix PATH : ${lib.makeBinPath [ gawk ]}
+  '';
+
   strictDeps = true;
   __structuredAttrs = true;
 
diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index 8dc2258a0594..b0cdff4f429f 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   makeWrapper,
-  gawk,
   perl,
   runtimeShellPackage,
   stdenv,
@@ -24,8 +23,6 @@ python3Packages.buildPythonApplication {
     patchShebangs common
     cd utils
 
-    substituteInPlace aa-remove-unknown \
-      --replace-fail "/lib/apparmor/rc.apparmor.functions" "${apparmor-init}/lib/apparmor/rc.apparmor.functions"
     substituteInPlace Makefile \
       --replace-fail "/usr/include/linux/capability.h" "${linuxHeaders}/include/linux/capability.h"
     sed -i -E 's/^(DESTDIR|BINDIR|PYPREFIX)=.*//g' Makefile
@@ -70,9 +67,9 @@ python3Packages.buildPythonApplication {
     "PYPREFIX="
   ];
 
+  # aa-remove-unknown is installed by apparmor-init.
   postInstall = ''
-    wrapProgram $out/bin/aa-remove-unknown \
-     --prefix PATH : ${lib.makeBinPath [ gawk ]}
+    ln -sf ${lib.getExe' apparmor-init "aa-remove-unknown"} $out/bin/aa-remove-unknown
   '';
 
   meta = libapparmor.meta // {
