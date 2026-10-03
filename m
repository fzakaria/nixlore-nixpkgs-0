From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_guile-hall:_0.4.1_=E2=86=92_0.6.0?=
Date: Sat, 03 Oct 2026 19:21:24 +0000
Message-ID: <569933.patch.11c37042d620@nixpkgs.nixlore.dev>
In-Reply-To: <569933@nixpkgs.nixlore.dev>
References: <569933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569933/commits/11c37042d6207f65c18ea176d14f3c6540768c3e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hall/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hall/package.nix b/pkgs/by-name/gu/guile-hall/package.nix
index 2ff9151135e2..1d3039a10fb7 100644
--- a/pkgs/by-name/gu/guile-hall/package.nix
+++ b/pkgs/by-name/gu/guile-hall/package.nix
@@ -8,17 +8,19 @@
   makeWrapper,
   guile,
   guile-config,
+  guile-lib,
+  guix,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-hall";
-  version = "0.4.1";
+  version = "0.6.0";
 
   src = fetchFromGitLab {
     owner = "a-sassmannshausen";
     repo = "guile-hall";
     rev = finalAttrs.version;
-    hash = "sha256-TUCN8kW44X6iGbSJURurcz/Tc2eCH1xgmXH1sMOMOXs=";
+    hash = "sha256-pDQlG3C6bCz4jowR4Y99p/CGSqLlw04MTiWS32h9Z4c=";
   };
 
   strictDeps = true;
@@ -26,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     guile
+    guix
     pkg-config
     texinfo
     makeWrapper
@@ -34,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     guile
     guile-config
+    guile-lib
   ];
 
   enableParallelBuilding = true;
