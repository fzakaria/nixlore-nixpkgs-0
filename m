From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] scalafmt: replace the install check with a passthru test
Date: Fri, 14 Aug 2026 21:13:18 +0000
Message-ID: <552790.patch.8a2a161ddba1@nixpkgs.nixlore.dev>
In-Reply-To: <552790@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790/commits/8a2a161ddba16a0dcb59b0395b3f2f397f57f4a2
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
 pkgs/by-name/sc/scalafmt/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index 41f8a7c6601f..c7c177e5e7b6 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -5,6 +5,7 @@
   coursier,
   makeWrapper,
   setJavaClassPath,
+  testers,
 }:
 
 let
@@ -22,7 +23,7 @@ let
     outputHash = "sha256-NTi63ufQE9FX6AR3TJMzE9rYm1FuKZVuXTTSaf3IxVc=";
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = baseName;
   inherit version;
 
@@ -43,17 +44,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  doInstallCheck = true;
+  passthru = {
+    updateScript = ./update.sh;
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/${baseName} --version | grep -q "${version}"
-
-    runHook postInstallCheck
-  '';
-
-  passthru.updateScript = ./update.sh;
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
 
   meta = {
     description = "Opinionated code formatter for Scala";
@@ -65,4 +60,4 @@ stdenv.mkDerivation {
     ];
     mainProgram = "scalafmt";
   };
-}
+})
