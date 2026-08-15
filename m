From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.signal: Add inputs and environment for passthru testing
Date: Sat, 15 Aug 2026 18:16:42 +0000
Message-ID: <553053.patch.6382be2c7c5b@nixpkgs.nixlore.dev>
In-Reply-To: <553053@nixpkgs.nixlore.dev>
References: <553053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553053/commits/6382be2c7c5b560d257cd9d996653f356e616373
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signal gained some more unit tests. Some of them in zplane.m create a
figure, which requires a graphics toolkit. gnuplot provides such a
toolkit and the fontconfig stuff is to make gnuplot happy.
---
 pkgs/development/octave-modules/signal/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
index 296278341448..c72607b1e2f0 100644
--- a/pkgs/development/octave-modules/signal/default.nix
+++ b/pkgs/development/octave-modules/signal/default.nix
@@ -3,6 +3,9 @@
   lib,
   fetchFromGitHub,
   control,
+  gnuplot,
+  makeFontsConf,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -21,6 +24,15 @@ buildOctavePackage rec {
     control
   ];
 
+  nativeOctavePkgTestInputs = [
+    gnuplot
+    writableTmpDirAsHomeHook
+  ];
+
+  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/signal/";
     license = lib.licenses.gpl3Plus;
