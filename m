From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio-plugins.input-overlay: fix building for aarch64
Date: Wed, 10 Sep 2025 05:23:23 +0000
Message-ID: <441672.patch.5beff2e759d7@nixpkgs.nixlore.dev>
In-Reply-To: <441672@nixpkgs.nixlore.dev>
References: <441672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441672/commits/5beff2e759d7b9ddc3ddabaa2b40f81284ec7913
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/input-overlay.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index f818cf689cb1..d556e6838f57 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  ninja,
   obs-studio,
   libuiohook,
   qtbase,
@@ -13,14 +14,14 @@
   SDL2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-input-overlay";
   version = "5.0.6";
 
   src = fetchFromGitHub {
     owner = "univrsal";
     repo = "input-overlay";
-    rev = "refs/tags/${version}";
+    tag = finalAttrs.version;
     hash = "sha256-ju4u7hhx+hTuq7Oh0DBPV8RRM8zqyyvYV74KymU0+2c=";
     fetchSubmodules = true;
   };
@@ -28,6 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    ninja
   ];
 
   buildInputs = [
@@ -47,7 +49,7 @@ stdenv.mkDerivation rec {
     libxkbfile
   ];
 
-  cmakeFlags = [
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isx86 [
     "-DCMAKE_CXX_FLAGS=-msse4.1"
   ];
 
@@ -62,8 +64,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/univrsal/input-overlay";
     maintainers = with lib.maintainers; [ glittershark ];
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    # never built on aarch64-linux since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
+    inherit (obs-studio.meta) platforms;
   };
-}
+})
