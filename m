From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audacious-plugins: Remove interim patches for libsidplay >= 3.0
Date: Sat, 05 Sep 2026 18:20:53 +0000
Message-ID: <560284.patch.4c498efa9bd8@nixpkgs.nixlore.dev>
In-Reply-To: <560284@nixpkgs.nixlore.dev>
References: <560284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560284/commits/4c498efa9bd8c828366c1644f4c2a33545711a31
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were needed for audacious-plugins 4.5.1, but are included in the
current release.
---
 pkgs/by-name/au/audacious-plugins/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
index dea257764ef8..9921fecc28ce 100644
--- a/pkgs/by-name/au/audacious-plugins/package.nix
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   alsa-lib,
   audacious-bare,
   curl,
@@ -58,18 +57,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch
-
-    # Remove when version >= 4.6
-    (fetchpatch {
-      name = "0001-audacious-plugins-sid-Use-new-sidplayfp-API.patch";
-      url = "https://github.com/audacious-media-player/audacious-plugins/commit/42c05763a136d6523d611473ff3701e2d9e30bec.patch";
-      hash = "sha256-bTC9nZFNwyo4PsGrLyDiQJDOrHTUDHUQaxEFe/wFPME=";
-    })
-    (fetchpatch {
-      name = "0002-audacious-plugins-sid-Support-version-3.0-of-libsidplayfp-version.patch";
-      url = "https://github.com/audacious-media-player/audacious-plugins/commit/2aaf45bd3840858e23b75d5863129a510299abd6.patch";
-      hash = "sha256-FbGLd3aiKeoJXKgTMIdI/oBEx5EzcqyhL0jWhG6Fyfw=";
-    })
   ];
 
   nativeBuildInputs = [
