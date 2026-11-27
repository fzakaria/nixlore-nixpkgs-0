From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fluidsynth: modernize
Date: Fri, 27 Nov 2026 22:23:18 +0000
Message-ID: <594361.patch.2d6fa2f9aa26@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/2d6fa2f9aa264eb6ebf55cd3160c94aaae3e0980
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88417c9bcd62b412a4ceefe3c29cf7607ff82d41)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 79 ++++++++++++++++----------
 1 file changed, 50 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index af6a0de3f6c9..c1006c8d4eeb 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -1,20 +1,25 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  buildPackages,
-  pkg-config,
-  cmake,
   alsa-lib,
+  cmake,
   libjack2,
-  libsndfile,
   libpulseaudio,
+  libsndfile,
+  pkg-config,
+  testers,
+  validatePkgConfig,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluidsynth";
   version = "2.6.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "FluidSynth";
     repo = "fluidsynth";
@@ -30,15 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    buildPackages.stdenv.cc
-    pkg-config
     cmake
+    pkg-config
+    validatePkgConfig
   ];
 
   buildInputs = [
-    stdenv.cc.cc.lib
-    libsndfile
     libjack2
+    libsndfile
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -46,42 +50,59 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-Denable-framework=off"
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-LINEAR" finalAttrs.passthru.signalsmith.linear.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-DSP" finalAttrs.passthru.signalsmith.dsp.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-HILBERT" finalAttrs.passthru.signalsmith.hilbert.outPath)
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "enable-framework" false);
 
-  passthru.signalsmith = {
-    dsp = fetchFromGitHub {
-      owner = "Signalsmith-Audio";
-      repo = "dsp";
-      tag = "v1.7.1";
-      hash = "sha256-6TCk3PDJApVnzv6YYDMlqEt5ydmEvYJWmcE8LrD0XEg=";
-    };
-    hilbert = fetchFromGitHub {
-      owner = "Signalsmith-Audio";
-      repo = "hilbert-iir";
-      tag = "1.0.0";
-      hash = "sha256-QSwj1hNdR60GK446jdlH7PPc5HEjmXihZdUfW/ZSC04=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    signalsmith = {
+      dsp = fetchFromGitHub {
+        owner = "Signalsmith-Audio";
+        repo = "dsp";
+        tag = "v1.7.1";
+        hash = "sha256-6TCk3PDJApVnzv6YYDMlqEt5ydmEvYJWmcE8LrD0XEg=";
+      };
+      hilbert = fetchFromGitHub {
+        owner = "Signalsmith-Audio";
+        repo = "hilbert-iir";
+        tag = "1.0.0";
+        hash = "sha256-QSwj1hNdR60GK446jdlH7PPc5HEjmXihZdUfW/ZSC04=";
+      };
+      linear = fetchFromGitHub {
+        owner = "Signalsmith-Audio";
+        repo = "linear";
+        tag = "0.3.1";
+        hash = "sha256-m8zQJeZCQcHIwcGq17F2bmuZc4g7mFsxzRCUEpUrkr4=";
+      };
     };
-    linear = fetchFromGitHub {
-      owner = "Signalsmith-Audio";
-      repo = "linear";
-      tag = "0.3.1";
-      hash = "sha256-m8zQJeZCQcHIwcGq17F2bmuZc4g7mFsxzRCUEpUrkr4=";
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
   };
 
   meta = {
-    changelog = "https://github.com/FluidSynth/fluidsynth/blob/${finalAttrs.src.tag}/doc/wiki/ChangeLog.md";
     description = "Real-time software synthesizer based on the SoundFont 2 specifications";
     homepage = "https://www.fluidsynth.org";
+    changelog = "https://github.com/FluidSynth/fluidsynth/blob/${finalAttrs.src.tag}/doc/wiki/ChangeLog.md";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       guylamar2006
     ];
     platforms = lib.platforms.unix;
     mainProgram = "fluidsynth";
+    cmakeConfigModules = [ "FluidSynth" ];
+    pkgConfigModules = [ "fluidsynth" ];
   };
 })
