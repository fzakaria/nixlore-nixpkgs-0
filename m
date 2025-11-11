From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] soundtracker: strict deps
Date: Tue, 11 Nov 2025 08:39:56 +0000
Message-ID: <460605.patch.f0a0f2a9fee1@nixpkgs.nixlore.dev>
In-Reply-To: <460605@nixpkgs.nixlore.dev>
References: <460605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460605/commits/f0a0f2a9fee10a20db5f4609f19b481c7f73e2e8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundtracker/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
index 3832f85b962c..95f2c644f31d 100644
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ b/pkgs/by-name/so/soundtracker/package.nix
@@ -13,6 +13,7 @@
   libxml2,
   libsndfile,
   libpulseaudio,
+  glib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,14 +57,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    SDL # AM_PATH_SDL
+    glib # glib-genmarshal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib # AM_PATH_ALSA
   ];
 
   buildInputs = [
     gtk2
-    SDL
+    SDL # found by AM_PATH_SDL
     jack2
     audiofile
     goocanvas
