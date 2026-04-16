From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mu: 1.12.13 -> 1.14.0
Date: Thu, 16 Apr 2026 19:11:10 +0000
Message-ID: <510690.patch.dd4fbaac806e@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/dd4fbaac806e442ee07ca05240ce9e32d09514e1
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mu/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 7ce80638d320..cf35c6ef0e5e 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -3,14 +3,15 @@
   stdenv,
   fetchFromGitHub,
   glibcLocales,
+  tzdata,
   meson,
   ninja,
   pkg-config,
   python3,
   cld2,
   cli11,
-  fmt_11,
-  coreutils,
+  fmt,
+  guile,
   emacs,
   glib,
   gmime3,
@@ -20,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mu";
-  version = "1.12.13";
+  version = "1.14.0";
 
   outputs = [
     "out"
@@ -31,16 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "djcb";
     repo = "mu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rz0bxgJtz4qHrfHRjJhnvxtFFNM89A39YH9oJ2YGC5g=";
+    hash = "sha256-bgPbXoeU0dRK93sE1ahkFIvKGns6P9U+NM01i0q1Fro=";
   };
 
   postPatch = ''
-    substituteInPlace lib/utils/mu-utils-file.cc \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
-    substituteInPlace lib/tests/bench-indexer.cc \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
-    substituteInPlace lib/mu-maildir.cc \
-      --replace-fail "/bin/mv" "${coreutils}/bin/mv"
     patchShebangs build-aux/date.py
   '';
 
@@ -67,9 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     cld2
     cli11
     emacs
-    fmt_11
+    fmt
     glib
     gmime3
+    guile
     texinfo
     xapian
   ];
@@ -87,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     python3
     glibcLocales
+    tzdata
   ];
 
   doCheck = true;
@@ -94,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests need a UTF-8 aware locale configured
   env.LANG = "C.UTF-8";
 
+  # The Guile test calls (setenv "TZ" "Europe/Helsinki") / (tzset), which
+  # requires timezone data at TZDIR; without it tzset silently falls back to UTC
+  env.TZDIR = "${tzdata}/share/zoneinfo";
+
   meta = {
     description = "Collection of utilities for indexing and searching Maildirs";
     license = lib.licenses.gpl3Plus;
