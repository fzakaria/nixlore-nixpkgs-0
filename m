From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] space-cadet-pinball: use unar to extract assets, minor clean up
Date: Sat, 10 Oct 2026 22:39:44 +0000
Message-ID: <572629.patch.4f8014ed556b@nixpkgs.nixlore.dev>
In-Reply-To: <572629@nixpkgs.nixlore.dev>
References: <572629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572629/commits/4f8014ed556bec3fc23b3c093b65664acf8dc00e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-cadet-pinball/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
index d10ad63b21a7..8ce79b2b759a 100644
--- a/pkgs/by-name/sp/space-cadet-pinball/package.nix
+++ b/pkgs/by-name/sp/space-cadet-pinball/package.nix
@@ -6,15 +6,14 @@
   cmake,
   SDL2,
   SDL2_mixer,
-  unrar,
+  unar,
 }:
 
 let
   assets = fetchzip {
     url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
     hash = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
-    stripRoot = false;
-    nativeBuildInputs = [ unrar ];
+    nativeBuildInputs = [ unar ];
   };
   darwinApp = "$out/Applications/SpaceCadetPinball.app/Contents";
   assetsDest =
@@ -27,7 +26,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "k4zmu2a";
     repo = "SpaceCadetPinball";
-    rev = "Release_${version}";
+    tag = "Release_${version}";
     hash = "sha256-W2P7Txv3RtmKhQ5c0+b4ghf+OMsN+ydUZt+6tB+LClM=";
   };
 
@@ -68,6 +67,10 @@ stdenv.mkDerivation rec {
       ${assets}/Sounds/*.WAV -t ${assetsDest}
   '';
 
+  passthru = {
+    inherit assets;
+  };
+
   meta = {
     description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
     homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
