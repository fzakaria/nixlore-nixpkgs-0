From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] giter8: group passthru attributes
Date: Fri, 14 Aug 2026 21:07:18 +0000
Message-ID: <552785.patch.c7f695ab00b6@nixpkgs.nixlore.dev>
In-Reply-To: <552785@nixpkgs.nixlore.dev>
References: <552785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552785/commits/c7f695ab00b6dcc1e3e4a76b1d93f9d2d9cf66d3
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/gi/giter8/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/gi/giter8/package.nix b/pkgs/by-name/gi/giter8/package.nix
index 85d70f633ef7..fcf5e2aa3899 100644
--- a/pkgs/by-name/gi/giter8/package.nix
+++ b/pkgs/by-name/gi/giter8/package.nix
@@ -46,24 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-<<<<<<< HEAD
-  passthru.updateScript = ./update.sh;
-||||||| parent of c92d524004a8 (giter8: group passthru attributes)
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/g8 --version | grep -q "${version}"
-  '';
-
-  passthru.updateScript = ./update.sh;
-=======
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/g8 --version | grep -q "${version}"
-  '';
-
   passthru = {
     updateScript = ./update.sh;
->>>>>>> c92d524004a8 (giter8: group passthru attributes)
 
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
