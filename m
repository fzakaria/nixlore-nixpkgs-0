From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fluidsynth: enable LADSPA, D-Bus, PipeWire and systemd support
Date: Fri, 27 Nov 2026 22:23:21 +0000
Message-ID: <594361.patch.fd57f01cd532@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/fd57f01cd53279397acb2b54c17a437f1caed335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79f07ee0d78b92a407e89e722511f1e8bfdc9982)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 41 ++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 9bd11ac0cbff..e557480dd5c2 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -5,14 +5,30 @@
   _experimental-update-script-combinators,
   alsa-lib,
   cmake,
+  dbus,
+  ladspa-header,
   libjack2,
   libpulseaudio,
   libsndfile,
+  llvmPackages,
   nix-update-script,
+  pipewire,
   pkg-config,
+  readline,
+  sdl3,
+  systemdLibs,
   testers,
   validatePkgConfig,
   versionCheckHook,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  dbusSupport ? stdenv.hostPlatform.isLinux,
+  jackSupport ? true,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
+  # GPL, and linked into libfluidsynth rather than just the CLI
+  readlineSupport ? false,
+  sdl3Support ? false,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,15 +59,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libjack2
+    ladspa-header
     libsndfile
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libpulseaudio
-  ];
+  ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional dbusSupport dbus
+  ++ lib.optional jackSupport libjack2
+  ++ lib.optional pipewireSupport pipewire
+  ++ lib.optional pulseaudioSupport libpulseaudio
+  ++ lib.optional readlineSupport readline
+  ++ lib.optional sdl3Support sdl3
+  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
+  ++ lib.optional systemdSupport systemdLibs;
 
   cmakeFlags = [
+    (lib.cmakeBool "enable-alsa" alsaSupport)
+    (lib.cmakeBool "enable-dbus" dbusSupport)
+    (lib.cmakeBool "enable-jack" jackSupport)
+    (lib.cmakeBool "enable-ladspa" true)
+    (lib.cmakeBool "enable-openmp" true)
+    (lib.cmakeBool "enable-pipewire" pipewireSupport)
+    (lib.cmakeBool "enable-pulseaudio" pulseaudioSupport)
+    (lib.cmakeBool "enable-readline" readlineSupport)
+    (lib.cmakeBool "enable-sdl3" sdl3Support)
+    (lib.cmakeBool "enable-systemd" systemdSupport)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-LINEAR" finalAttrs.passthru.signalsmith.linear.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-DSP" finalAttrs.passthru.signalsmith.dsp.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-HILBERT" finalAttrs.passthru.signalsmith.hilbert.outPath)
