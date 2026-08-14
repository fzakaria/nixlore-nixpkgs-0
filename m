From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] giter8: replace the install check with a passthru test
Date: Fri, 14 Aug 2026 21:07:17 +0000
Message-ID: <552785.patch.fef19552eeb1@nixpkgs.nixlore.dev>
In-Reply-To: <552785@nixpkgs.nixlore.dev>
References: <552785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552785/commits/fef19552eeb1f562badf8678194d6bf7b53820d5
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two checked the same thing. testers.testVersion on
finalAttrs.finalPackage keeps the coverage -- ofborg and reviewers run
passthru.tests -- without re-running the check on every local rebuild,
and tests overrides rather than a re-called package.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/gi/giter8/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/giter8/package.nix b/pkgs/by-name/gi/giter8/package.nix
index 9db761852d2b..85d70f633ef7 100644
--- a/pkgs/by-name/gi/giter8/package.nix
+++ b/pkgs/by-name/gi/giter8/package.nix
@@ -6,7 +6,6 @@
   makeWrapper,
   setJavaClassPath,
   testers,
-  giter8,
 }:
 
 let
@@ -24,7 +23,7 @@ let
     outputHash = "sha256-MrFuyktyXADZ8lh/vzpVNi12IbKjM/Q8P7X8EE4KFNo=";
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
 
   strictDeps = true;
@@ -47,16 +46,29 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+<<<<<<< HEAD
+  passthru.updateScript = ./update.sh;
+||||||| parent of c92d524004a8 (giter8: group passthru attributes)
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/g8 --version | grep -q "${version}"
   '';
 
   passthru.updateScript = ./update.sh;
+=======
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/g8 --version | grep -q "${version}"
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+>>>>>>> c92d524004a8 (giter8: group passthru attributes)
 
-  passthru.tests.version = testers.testVersion {
-    package = giter8;
-    command = "g8 --version";
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "g8 --version";
+    };
   };
 
   meta = {
@@ -68,4 +80,4 @@ stdenv.mkDerivation {
     changelog = "https://github.com/foundweekends/giter8/releases/tag/v${version}";
     mainProgram = "g8";
   };
-}
+})
