From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fluidsynth: 2.5.6 -> 2.6.3
Date: Fri, 27 Nov 2026 22:23:17 +0000
Message-ID: <594361.patch.79295a85896b@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/79295a85896b75331977ab0e5be733f1e670119b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.3
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.2
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.1
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.0
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.5.7

(cherry picked from commit 06fcbaa5eef5489dd54baa097074f9e3e26f2673)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 30 ++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 13b0587b9f22..af6a0de3f6c9 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluidsynth";
-  version = "2.5.6";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "FluidSynth";
     repo = "fluidsynth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q4NdfemCprYEYCrKlHumeRM8TyNz8eJcFM18EsB0p0c=";
+    hash = "sha256-FsGVQlxH87P5FlCS087WQ40bA/sDlbVtG8giVZog0zM=";
     fetchSubmodules = true;
   };
 
@@ -47,10 +47,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-Denable-framework=off"
-    "-Dosal=cpp11"
-    "-Denable-libinstpatch=0"
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-LINEAR" finalAttrs.passthru.signalsmith.linear.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-DSP" finalAttrs.passthru.signalsmith.dsp.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SIGNALSMITH-HILBERT" finalAttrs.passthru.signalsmith.hilbert.outPath)
   ];
 
+  passthru.signalsmith = {
+    dsp = fetchFromGitHub {
+      owner = "Signalsmith-Audio";
+      repo = "dsp";
+      tag = "v1.7.1";
+      hash = "sha256-6TCk3PDJApVnzv6YYDMlqEt5ydmEvYJWmcE8LrD0XEg=";
+    };
+    hilbert = fetchFromGitHub {
+      owner = "Signalsmith-Audio";
+      repo = "hilbert-iir";
+      tag = "1.0.0";
+      hash = "sha256-QSwj1hNdR60GK446jdlH7PPc5HEjmXihZdUfW/ZSC04=";
+    };
+    linear = fetchFromGitHub {
+      owner = "Signalsmith-Audio";
+      repo = "linear";
+      tag = "0.3.1";
+      hash = "sha256-m8zQJeZCQcHIwcGq17F2bmuZc4g7mFsxzRCUEpUrkr4=";
+    };
+  };
+
   meta = {
     changelog = "https://github.com/FluidSynth/fluidsynth/blob/${finalAttrs.src.tag}/doc/wiki/ChangeLog.md";
     description = "Real-time software synthesizer based on the SoundFont 2 specifications";
