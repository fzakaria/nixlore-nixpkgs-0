From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinentry: refactor package, add pinentry_mac, and unify Darwin selection
Date: Sun, 21 Jun 2026 14:59:01 +0000
Message-ID: <533941.patch.bf9a4c2f1a31@nixpkgs.nixlore.dev>
In-Reply-To: <533941@nixpkgs.nixlore.dev>
References: <533941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533941/commits/bf9a4c2f1a31c1bf368f5b5b0786773b6d702c06
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/tools/security/pinentry/default.nix | 39 +++++++++++++++++++++---
 pkgs/tools/security/pinentry/mac.nix     | 10 +++---
 pkgs/top-level/all-packages.nix          |  5 ++-
 3 files changed, 42 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index bbda793a4448..30eeb54a1ae7 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchFromGitHub,
   fetchpatch,
   pkg-config,
   autoreconfHook,
@@ -16,6 +17,11 @@
   gcr,
   withLibsecret ? true,
   libsecret,
+  makeBinaryWrapper,
+  texinfo,
+  common-updater-scripts,
+  writers,
+  re-plistbuddy,
 }:
 
 let
@@ -65,15 +71,18 @@ let
       enableFeaturePinentry =
         f: lib.enableFeature (lib.elem f buildFlavors) ("pinentry-" + flavorInfo.${f}.flag);
     in
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation (finalAttrs: {
       pname = "pinentry-${pinentryExtraPname}";
       version = "1.3.2";
 
       src = fetchurl {
-        url = "mirror://gnupg/pinentry/pinentry-${version}.tar.bz2";
+        url = "mirror://gnupg/pinentry/pinentry-${finalAttrs.version}.tar.bz2";
         hash = "sha256-jphu2IVhtNpunv4MVPpMqJIwNcmSZN8LBGRJfF+5Tp4=";
       };
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       nativeBuildInputs = [
         pkg-config
         autoreconfHook
@@ -97,7 +106,7 @@ let
       ++ lib.optionals (lib.elem "gtk2" buildFlavors) [
         (fetchpatch {
           url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch";
-          sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
+          hash = "sha256-zUHrYpy68Fo74arWSLwUHb+zYz39l8fT/7S54VdXIZc=";
         })
       ];
 
@@ -142,9 +151,25 @@ let
         maintainers = with lib.maintainers; [ fpletz ];
         mainProgram = "pinentry";
       };
-    };
+    });
+
+  pinentry_mac = import ./mac.nix {
+    inherit
+      lib
+      stdenv
+      fetchFromGitHub
+      autoreconfHook
+      libassuan
+      libgpg-error
+      makeBinaryWrapper
+      texinfo
+      common-updater-scripts
+      writers
+      re-plistbuddy
+      ;
+  };
 in
-{
+rec {
   pinentry-curses = buildPinentry "curses" [
     "curses"
     "tty"
@@ -183,4 +208,8 @@ in
     "qt"
     "emacs"
   ];
+
+  inherit pinentry_mac;
+
+  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
 }
diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 6b354ef48d23..23dc15603519 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -12,7 +12,7 @@
   re-plistbuddy,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pinentry-mac";
 
   # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "GPGTools";
     repo = "pinentry";
-    rev = "v${version}";
-    sha256 = "sha256-QnDuqFrI/U7aZ5WcOCp5vLE+w59LVvDGOFNQy9fSy70=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QnDuqFrI/U7aZ5WcOCp5vLE+w59LVvDGOFNQy9fSy70=";
   };
 
   patches = [
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     makeBinaryWrapper
@@ -104,4 +106,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.darwin;
     mainProgram = "pinentry-mac";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 748f61a2ba44..4c3aaa8f0a6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2106,7 +2106,7 @@ with pkgs;
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
 
   gnupg24 = callPackage ../tools/security/gnupg/24.nix {
-    pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+    pinentry = (callPackages ../tools/security/pinentry { }).pinentry;
   };
   gnupg = gnupg24;
   gnupgMinimal = gnupg.override {
@@ -2783,10 +2783,9 @@ with pkgs;
     pinentry-qt
     pinentry-tty
     pinentry-all
+    pinentry_mac
     ;
 
-  pinentry_mac = callPackage ../tools/security/pinentry/mac.nix { };
-
   plan9port = callPackage ../tools/system/plan9port {
     inherit (darwin) DarwinTools;
   };
