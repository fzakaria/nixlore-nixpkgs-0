From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/52] aeolus-stops: switch to finalAttrs, hardcode subdir string, fully qualify lib attributes
Date: Sat, 21 Feb 2026 14:28:04 +0000
Message-ID: <492790.patch.2ad7a28bed1d@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/2ad7a28bed1d77d13200796865cbf49786ee1670
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeolus-stops/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
index 5d3808bbe0d3..1196d309f530 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -4,25 +4,23 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stops";
   version = "0.4.0";
 
   src = fetchurl {
-    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/stops-${version}.tar.bz2";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/stops-${finalAttrs.version}.tar.bz2";
     hash = "sha256-DnmguOAGyw9nv88ekJfbC04Qwbsw5tXEAaKeiCQR/LA=";
   };
 
   outputHashMode = "recursive";
   outputHash = "sha256-gGHowq7g7MZmnhrpqG+3wNLwQCtpiBB88euIKeQIpJ0=";
 
-  subdir = "share/Aeolus/stops";
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/${subdir}
-    cp -r * $out/${subdir}
+    mkdir -p $out/share/Aeolus/stops
+    cp -r * $out/share/Aeolus/stops
 
     runHook postInstall
   '';
@@ -36,4 +34,4 @@ stdenvNoCC.mkDerivation rec {
       nico202
     ];
   };
-}
+})
