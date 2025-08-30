From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.licenses: replace classpath license with exception
Date: Sat, 30 Aug 2025 13:10:53 +0000
Message-ID: <438617.patch.65d7c490c093@nixpkgs.nixlore.dev>
In-Reply-To: <438617@nixpkgs.nixlore.dev>
References: <438617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438617/commits/65d7c490c09322826ef1c64abff34f900e3f0942
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GPL-2.0-with-classpath-exception is deprecated in spdx and the exception Classpath-exception-2.0 should be used instead.
Other Classpath license hace also benn replaced with it.
---
 lib/licenses.nix                              | 20 +++++--------------
 .../editors/greenfoot/default.nix             |  5 ++++-
 pkgs/by-name/bl/bluej/package.nix             |  5 ++++-
 pkgs/by-name/jo/jol/package.nix               |  5 ++++-
 pkgs/by-name/op/openjfx/package.nix           |  5 ++++-
 pkgs/by-name/vi/visualvm/package.nix          |  5 ++++-
 pkgs/development/compilers/abcl/default.nix   |  5 ++++-
 .../community-edition/buildGraalvm.nix        |  3 ++-
 .../compilers/temurin-bin/jdk-darwin-base.nix |  5 ++++-
 .../compilers/temurin-bin/jdk-linux-base.nix  |  5 ++++-
 .../linux/firmware/ath9k/default.nix          |  3 ++-
 11 files changed, 41 insertions(+), 25 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ce3c05bad007..72eb6d228bd0 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -439,6 +439,11 @@ lib.mapAttrs mkLicense (
       fullName = "CeCILL-C Free Software License Agreement";
     };
 
+    classpathException20 = {
+      spdxId = "Classpath-exception-2.0";
+      fullName = "Classpath exception 2.0";
+    };
+
     cockroachdb-community-license = {
       fullName = "CockroachDB Community License Agreement";
       url = "https://www.cockroachlabs.com/cockroachdb-community-license/";
@@ -645,16 +650,6 @@ lib.mapAttrs mkLicense (
       fullName = "GNU General Public License v2.0 only";
     };
 
-    gpl2Classpath = {
-      spdxId = "GPL-2.0-with-classpath-exception";
-      fullName = "GNU General Public License v2.0 only (with Classpath exception)";
-    };
-
-    gpl2ClasspathPlus = {
-      fullName = "GNU General Public License v2.0 or later (with Classpath exception)";
-      url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
-    };
-
     gpl2UBDLPlus = {
       fullName = "GNU General Public License v3.0 or later (with UBDL exception)";
       url = "https://spdx.org/licenses/UBDL-exception.html";
@@ -680,11 +675,6 @@ lib.mapAttrs mkLicense (
       fullName = "GNU General Public License v3.0 or later";
     };
 
-    gpl3ClasspathPlus = {
-      fullName = "GNU General Public License v3.0 or later (with Classpath exception)";
-      url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
-    };
-
     giftware = {
       spdxId = "Giftware";
       fullName = "Giftware License";
diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
index 4b1ff0007b45..b2830b4b09d1 100644
--- a/pkgs/applications/editors/greenfoot/default.nix
+++ b/pkgs/applications/editors/greenfoot/default.nix
@@ -55,7 +55,10 @@ stdenv.mkDerivation rec {
     description = "Simple integrated development environment for Java";
     homepage = "https://www.greenfoot.org/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.gpl2ClasspathPlus;
+    license = with licenses; [
+      gpl2Plus
+      classpathException20
+    ];
     mainProgram = "greenfoot";
     maintainers = [ maintainers.chvp ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index ff2238a5323a..7d71ce926e62 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation rec {
     description = "Simple integrated development environment for Java";
     homepage = "https://www.bluej.org/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.gpl2ClasspathPlus;
+    license = with lib.licenses; [
+      gpl2Plus
+      classpathException20
+    ];
     mainProgram = "bluej";
     maintainers = with lib.maintainers; [ chvp ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
index b486d4fcfebf..0e333f57ceee 100644
--- a/pkgs/by-name/jo/jol/package.nix
+++ b/pkgs/by-name/jo/jol/package.nix
@@ -47,7 +47,10 @@ maven.buildMavenPackage rec {
     '';
     homepage = "https://openjdk.org/projects/code-tools/jol/";
     changelog = "https://github.com/openjdk/jol/releases/tag/${version}";
-    license = lib.licenses.gpl2ClasspathPlus;
+    license = with lib.licenses; [
+      gpl2Plus
+      classpathException20
+    ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 6e188f0cb8af..04c6006d723d 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -190,7 +190,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Next-generation Java client toolkit";
     homepage = "https://openjdk.org/projects/openjfx/";
-    license = lib.licenses.gpl2Classpath;
+    license = with lib.licenses; [
+      gpl2
+      classpathException20
+    ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/vi/visualvm/package.nix b/pkgs/by-name/vi/visualvm/package.nix
index 2faa90cbf9b6..74e940a72963 100644
--- a/pkgs/by-name/vi/visualvm/package.nix
+++ b/pkgs/by-name/vi/visualvm/package.nix
@@ -50,7 +50,10 @@ stdenv.mkDerivation rec {
       SE platform.
     '';
     homepage = "https://visualvm.github.io";
-    license = licenses.gpl2ClasspathPlus;
+    license = with licenses; [
+      gpl2Plus
+      classpathException20
+    ];
     platforms = platforms.all;
     maintainers = with maintainers; [
       michalrus
diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
index 4d1d5daf58b4..bc00e173ac24 100644
--- a/pkgs/development/compilers/abcl/default.nix
+++ b/pkgs/development/compilers/abcl/default.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "JVM-based Common Lisp implementation";
     homepage = "https://common-lisp.net/project/armedbear/";
-    license = lib.licenses.gpl2Classpath;
+    license = with lib.licenses; [
+      gpl2
+      classpathException20
+    ];
     mainProgram = "abcl";
     teams = [ lib.teams.lisp ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index c3a5f7aded18..6b267ce0ca3d 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -258,7 +258,8 @@ let
             description = "High-Performance Polyglot VM";
             license = with licenses; [
               upl
-              gpl2Classpath
+              gpl2
+              classpathException20
               bsd3
             ];
             sourceProvenance = with sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
index 6bd22f31ae0b..ecd34e60221c 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
@@ -74,7 +74,10 @@ let
     };
 
     meta = with lib; {
-      license = licenses.gpl2Classpath;
+      license = with licenses; [
+        gpl2
+        classpathException20
+      ];
       sourceProvenance = with sourceTypes; [
         binaryNativeCode
         binaryBytecode
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index f8bc5452f58e..9b1cb142f5f8 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -130,7 +130,10 @@ let
     };
 
     meta = with lib; {
-      license = licenses.gpl2Classpath;
+      license = with licenses; [
+        gpl2
+        classpathException20
+      ];
       sourceProvenance = with sourceTypes; [
         binaryNativeCode
         binaryBytecode
diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 96a55187ecc5..5c9660968579 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -164,7 +164,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       # see NOTICE.txt for details
       bsd3 # almost everything; "the ClearBSD licence"
-      gpl2ClasspathPlus # **/*cmnos_printf.c, only three files
+      gpl2Plus # **/*cmnos_printf.c, only three files
+      classpathException20 # **/*cmnos_printf.c, only three files
       mit # **/xtos, **/xtensa
     ];
 
