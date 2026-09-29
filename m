From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pulseaudio: gate fftw on !libOnly
Date: Tue, 29 Sep 2026 02:58:14 +0000
Message-ID: <568091.patch.1c29f60114a7@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/1c29f60114a7a8fab632a12a7c5e026fb2ba1417
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c2ba9bcbe03bc7cf2bd72faaeb3401c7763c5d3)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index fc297aef4967..0624e05f164d 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -137,7 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     soxr
     speexdsp
-    fftwFloat
     check
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
@@ -151,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!libOnly) (
     [
+      fftwFloat
       libasyncns
       webrtc-audio-processing_1
     ]
@@ -204,6 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "database" "simple")
     (lib.mesonBool "doxygen" false)
     (lib.mesonEnable "elogind" false)
+    (lib.mesonEnable "fftw" (!libOnly))
     (lib.mesonEnable "glib" glibSupport)
     # gsettings does not support cross-compilation
     (lib.mesonEnable "gsettings" gsettingsSupport)
