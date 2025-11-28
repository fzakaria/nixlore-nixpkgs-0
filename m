From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] refactor(webcamize): use finalAttrs, remove makeWrapper and parallelBuilding
Date: Fri, 28 Nov 2025 22:25:51 +0000
Message-ID: <466081.patch.20e0b0354040@nixpkgs.nixlore.dev>
In-Reply-To: <466081@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081/commits/20e0b035404078be8b4826c060f9824aa8195471
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcamize/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
index bb5ec4b4d65f..74b97bed57d2 100644
--- a/pkgs/by-name/we/webcamize/package.nix
+++ b/pkgs/by-name/we/webcamize/package.nix
@@ -3,26 +3,24 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  makeWrapper,
   ffmpeg,
   libgphoto2,
   kmod,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "webcamize";
   version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "cowtoolz";
     repo = "webcamize";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-rmATEcAcngCHidMFXNocrhP06LKNLEb+9jfFMGL4AKU=";
   };
 
   nativeBuildInputs = [
     pkg-config
-    makeWrapper
   ];
 
   buildInputs = [
@@ -31,8 +29,6 @@ stdenv.mkDerivation rec {
     kmod
   ];
 
-  enableParallelBuilding = true;
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {
@@ -43,10 +39,10 @@ stdenv.mkDerivation rec {
       many webcams that don't work out of the box on Linux up and running.
     '';
     homepage = "https://github.com/cowtoolz/webcamize";
-    changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${version}";
+    changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ManUtopiK ];
     mainProgram = "webcamize";
   };
-}
+})
