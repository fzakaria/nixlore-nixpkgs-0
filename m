From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vesktop: 1.6.1 -> 1.6.3
Date: Sat, 03 Jan 2026 14:32:55 +0000
Message-ID: <476611.patch.307c6b2d5735@nixpkgs.nixlore.dev>
In-Reply-To: <476611@nixpkgs.nixlore.dev>
References: <476611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476611/commits/307c6b2d573523b599b116a44a3b22b98bc187c2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16243ae5679223e006736f44184f2fe7b7d44208)
---
 pkgs/by-name/ve/vesktop/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index b72a7346ab3c..f6c9f3c1c639 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -26,13 +26,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.6.1";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZFAsyH+5duKerZissOR/lESLetqqEMLk86msLlQO1xU=";
+    hash = "sha256-Ceo66G9Dhz6cL4PlXXrM0Es9QrqFCvlaHgvP/c1aJfQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 2;
-    hash = "sha256-7fYD4lTSLCMOa+CqGlL45Mjw6qMfIJddPcRF5/dGGrk=";
+    hash = "sha256-H5O08/2cWNj1KfYV1be+uYobDYGEdEfO0nlazbtiqvc=";
   };
 
   nativeBuildInputs = [
@@ -72,10 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  patches = [
-    ./fix_read_only_settings.patch
-  ]
-  ++ lib.optional withSystemVencord (
+  patches = lib.optional withSystemVencord (
     replaceVars ./use_system_vencord.patch {
       inherit vencord;
     }
