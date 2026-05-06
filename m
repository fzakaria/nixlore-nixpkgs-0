From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] audacious-plugins: Fix support for libsidplay >= 3.0
Date: Wed, 06 May 2026 00:32:01 +0000
Message-ID: <517074.patch.aa0d0cb777b3@nixpkgs.nixlore.dev>
In-Reply-To: <517074@nixpkgs.nixlore.dev>
References: <517074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517074/commits/aa0d0cb777b3cc4cde2ec4fb151bd9280fb35f39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacious-plugins/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
index b954bcdef991..e46343068b56 100644
--- a/pkgs/by-name/au/audacious-plugins/package.nix
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   alsa-lib,
   audacious-bare,
   curl,
@@ -24,6 +25,7 @@
   libogg,
   libopenmpt,
   libpulseaudio,
+  libresidfp,
   libsamplerate,
   libsidplayfp,
   libsndfile,
@@ -54,7 +56,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-HfO59DOIYsEpBzUyaLYh/gXfz+zvH8lIY2yBVCn3wks=";
   };
 
-  patches = [ ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch ];
+  patches = [
+    ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch
+
+    # Remove when version >= 4.6
+    (fetchpatch {
+      name = "0001-audacious-plugins-sid-Use-new-sidplayfp-API.patch";
+      url = "https://github.com/audacious-media-player/audacious-plugins/commit/42c05763a136d6523d611473ff3701e2d9e30bec.patch";
+      hash = "sha256-bTC9nZFNwyo4PsGrLyDiQJDOrHTUDHUQaxEFe/wFPME=";
+    })
+    (fetchpatch {
+      name = "0002-audacious-plugins-sid-Support-version-3.0-of-libsidplayfp-version.patch";
+      url = "https://github.com/audacious-media-player/audacious-plugins/commit/2aaf45bd3840858e23b75d5863129a510299abd6.patch";
+      hash = "sha256-FbGLd3aiKeoJXKgTMIdI/oBEx5EzcqyhL0jWhG6Fyfw=";
+    })
+  ];
 
   nativeBuildInputs = [
     meson
@@ -85,6 +101,7 @@ stdenv.mkDerivation rec {
     libnotify
     libogg
     libpulseaudio
+    libresidfp
     libsamplerate
     libsidplayfp
     libsndfile
