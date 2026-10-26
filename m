From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: 26Q3 -> 26Q4
Date: Mon, 26 Oct 2026 12:11:46 +0000
Message-ID: <579199.patch.78b357e5769f@nixpkgs.nixlore.dev>
In-Reply-To: <579199@nixpkgs.nixlore.dev>
References: <579199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579199/commits/78b357e5769fa16af5bbe4c1afda1df9da0be751
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/The-OpenROAD-Project/OpenROAD/compare/26Q3...26Q4
Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/op/openroad/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 3a0a272a700b..5631a9a1914a 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   yaml-cpp,
 
   # nativeBuildInputs
@@ -44,7 +43,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openroad";
-  version = "26Q3";
+  version = "26Q4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "OpenROAD";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-jElAb8mM2lhGwa8wTONfQgs7esL9p1beAReJXAWns9o=";
+    hash = "sha256-6DTXTlgRysxhphUx3TyZvC5p8rZ/XkHxJriLHLD8V20=";
   };
 
   nativeBuildInputs = [
@@ -110,18 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libx11 ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
 
-  patches = [
-    # Fix UB in OpenSTA dcalc tests: fake Pin* pointers dereference via
-    # PinIdLess comparator, crashing with GCC 15's hardened vector bounds check.
-    # https://github.com/The-OpenROAD-Project/OpenSTA/pull/346
-    (fetchpatch {
-      url = "https://github.com/gonsolo/OpenSTA/commit/0e40b4f8a1c4b6af7225da31cd88a1d29d8a04a2.patch";
-      hash = "sha256-W9USjqp/hL1s3w3nKVMo/a5aSkeQ4Lp7gqASbZSlo9Y=";
-      stripLen = 1;
-      extraPrefix = "src/sta/";
-    })
-  ];
-
   postPatch = ''
     patchShebangs etc/
     # New in 26Q3: src/web's CMakeLists.txt invokes these scripts directly
@@ -190,6 +177,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkPhase = ''
     runHook preCheck
+    # New in 26Q4: several gui.*_headless tests start a real QApplication,
+    # which needs a Qt platform plugin even though the sandbox has no display.
+    export QT_QPA_PLATFORM=offscreen
+    export QT_PLUGIN_PATH=${libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}
     make test
     runHook postCheck
   '';
