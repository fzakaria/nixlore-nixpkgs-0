From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] audio-mirroring: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:31 +0000
Message-ID: <552408.patch.e3cdfba8540b@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/e3cdfba8540b5441387df1078810e688cb4976a0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-mirroring/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audio-mirroring/package.nix b/pkgs/by-name/au/audio-mirroring/package.nix
index 975a56206512..19403089becc 100644
--- a/pkgs/by-name/au/audio-mirroring/package.nix
+++ b/pkgs/by-name/au/audio-mirroring/package.nix
@@ -16,19 +16,19 @@
   wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "audio-mirroring";
   version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "mkg20001";
     repo = "audio-mirroring";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Idu15ZfY8JYVZhub0LRXYtWdiVCMVRyC3MVTX4JcbzY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-kiDGCl3De5dhDwwCf1F38gnGtfNpAVot0G0+Gxmyyp0=";
   };
 
@@ -59,4 +59,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "audio-mirroring";
   };
-}
+})
