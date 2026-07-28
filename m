From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] picolibc: use stdenvNoLibc for no circular dep
Date: Tue, 28 Jul 2026 14:41:02 +0000
Message-ID: <546709.patch.c72a17370dbd@nixpkgs.nixlore.dev>
In-Reply-To: <546709@nixpkgs.nixlore.dev>
References: <546709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546709/commits/c72a17370dbd2eb51da3a80bcc3ca1dedec6e73c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copies from newlib’s package.nix

Picolibc is a C lib, & in order to prepare picolibc as a valid Nixpkgs
libc, we must switch from stdenv → stdenvNoLibc so it’s not dependent on
a C lib.
---
 pkgs/by-name/pi/picolibc/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index aa5aaf9c170d..f239707d3ede 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoLibc,
   fetchFromGitHub,
   lib,
   meson,
@@ -19,8 +19,8 @@
 
   # Testing options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L75
-  picolib ? stdenv.hostPlatform.isNone,
-  semihost ? stdenv.hostPlatform.isNone,
+  picolib ? stdenvNoLibc.hostPlatform.isNone,
+  semihost ? stdenvNoLibc.hostPlatform.isNone,
 
   # Stdio Options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L114
@@ -34,7 +34,7 @@
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L129
   io-float-exact ? true,
   atomic-ungetc ? true,
-  posix-console ? !stdenv.hostPlatform.isNone,
+  posix-console ? !stdenvNoLibc.hostPlatform.isNone,
   format-default ? "double",
   printf-aliases ? true,
   io-percent-b ? false,
@@ -55,7 +55,7 @@
 
   # Startup/shutdown options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L198
-  picocrt ? stdenv.hostPlatform.isNone,
+  picocrt ? stdenvNoLibc.hostPlatform.isNone,
   picocrt-enable-mmu ? true,
   picocrt-lib ? true,
   picoexit ? true,
@@ -65,7 +65,7 @@
   # Legacy (non-picoexit) startup/shutdown options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L217
   newlib-atexit-dynamic-alloc ? false,
-  newlib-global-atexit ? !stdenv.hostPlatform.isNone,
+  newlib-global-atexit ? !stdenvNoLibc.hostPlatform.isNone,
   newlib-register-fini ? false,
 
   # Malloc options
@@ -80,9 +80,9 @@
   # TLS storage options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L244
   thread-local-storage ? "picolibc",
-  tls-model ? if stdenv.hostPlatform.isNone then "local-exec" else "global-dynamic",
+  tls-model ? if stdenvNoLibc.hostPlatform.isNone then "local-exec" else "global-dynamic",
   newlib-global-errno ? false,
-  errno-function ? if stdenv.hostPlatform.isNone then "false" else "auto",
+  errno-function ? if stdenvNoLibc.hostPlatform.isNone then "false" else "auto",
   tls-rp2040 ? false,
 
   # Math options
@@ -92,9 +92,9 @@
 let
   inherit (lib.strings) mesonBool mesonOption;
 
-  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  canExecute = stdenvNoLibc.buildPlatform.canExecute stdenvNoLibc.hostPlatform;
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "picolibc";
   version = "1.8.9-2";
   strictDeps = true;
