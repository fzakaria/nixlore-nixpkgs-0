From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] soundtracker: add pulse support
Date: Tue, 11 Nov 2025 08:39:55 +0000
Message-ID: <460605.patch.41b2a9af7cc1@nixpkgs.nixlore.dev>
In-Reply-To: <460605@nixpkgs.nixlore.dev>
References: <460605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460605/commits/41b2a9af7cc1bdc5377fc0eeb86f48643f055887
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundtracker/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
index 8462361e96b8..3832f85b962c 100644
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ b/pkgs/by-name/so/soundtracker/package.nix
@@ -12,6 +12,7 @@
   goocanvas, # graphical envelope editing
   libxml2,
   libsndfile,
+  libpulseaudio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2 # found by PKG_CHECK_MODULES
     libsndfile
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib # found by AM_PATH_ALSA
+    libpulseaudio # found by PKG_CHECK_MODULES
+  ];
 
   meta = with lib; {
     description = "Music tracking tool similar in design to the DOS program FastTracker and the Amiga legend ProTracker";
