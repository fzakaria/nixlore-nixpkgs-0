From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespot: 0.6.0 -> 0.7.0
Date: Wed, 27 Aug 2025 14:39:04 +0000
Message-ID: <437539.patch.018aa6d4d08f@nixpkgs.nixlore.dev>
In-Reply-To: <437539@nixpkgs.nixlore.dev>
References: <437539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437539/commits/018aa6d4d08f35717fd0a88ac5b91ce68fb624f1
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index 0c13f34b443b..8daad5ed3d2f 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -18,20 +18,21 @@
   withMDNS ? true,
   withDNS-SD ? false,
   avahi-compat,
+  tlsBackend ? "native-tls", # "native-tls" "rustls-tls-native-roots" "rustls-tls-webpki-roots"
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "librespot";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "librespot-org";
     repo = "librespot";
     rev = "v${version}";
-    sha256 = "sha256-dGQDRb7fgIkXelZKa+PdodIs9DxbgEMlVGJjK/hU3Mo=";
+    hash = "sha256-IsHyYH4RDMRqXLNv6RZNzRTl3+zxan0TM/bjHoZC8YA=";
   };
 
-  cargoHash = "sha256-SqvJSHkyd1IicT6c4pE96dBJNNodULhpyG14HRGVWCk=";
+  cargoHash = "sha256-1Jc7gfnrsvk3Lcrvq0jV78IMKAnMDsW3nDr1W34PVmE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -50,14 +51,16 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optional withPulseAudio libpulseaudio;
 
   buildNoDefaultFeatures = true;
-  buildFeatures =
-    lib.optional withRodio "rodio-backend"
-    ++ lib.optional withMDNS "with-libmdns"
-    ++ lib.optional withDNS-SD "with-dns-sd"
-    ++ lib.optional withALSA "alsa-backend"
-    ++ lib.optional withAvahi "with-avahi"
-    ++ lib.optional withPortAudio "portaudio-backend"
-    ++ lib.optional withPulseAudio "pulseaudio-backend";
+  buildFeatures = [
+    tlsBackend
+  ]
+  ++ lib.optional withRodio "rodio-backend"
+  ++ lib.optional withMDNS "with-libmdns"
+  ++ lib.optional withDNS-SD "with-dns-sd"
+  ++ lib.optional withALSA "alsa-backend"
+  ++ lib.optional withAvahi "with-avahi"
+  ++ lib.optional withPortAudio "portaudio-backend"
+  ++ lib.optional withPulseAudio "pulseaudio-backend";
 
   postFixup = lib.optionalString withALSA ''
     wrapProgram "$out/bin/librespot" \
