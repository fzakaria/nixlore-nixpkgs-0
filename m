From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimodem: modernize
Date: Sun, 08 Nov 2026 13:39:02 +0000
Message-ID: <584947.patch.4e56f2380387@nixpkgs.nixlore.dev>
In-Reply-To: <584947@nixpkgs.nixlore.dev>
References: <584947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584947/commits/4e56f23803879686330bbafa21da058bf63a8f7c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimodem/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mi/minimodem/package.nix b/pkgs/by-name/mi/minimodem/package.nix
index 93d7875e3787..c21e67095303 100644
--- a/pkgs/by-name/mi/minimodem/package.nix
+++ b/pkgs/by-name/mi/minimodem/package.nix
@@ -6,22 +6,22 @@
   autoconf,
   automake,
   libtool,
-  fftw,
-  fftwSinglePrec,
+  fftwFloat,
   alsa-lib,
   libsndfile,
   libpulseaudio,
+  autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.24-1";
   pname = "minimodem";
 
   src = fetchFromGitHub {
     owner = "kamalmostafa";
     repo = "minimodem";
-    rev = "${pname}-${version}";
-    sha256 = "1b5xy36fjcp7vkp115dpx4mlmqg2fc7xvxdy648fb8im953bw7ql";
+    tag = "minimodem-${finalAttrs.version}";
+    hash = "sha256-FB++Rkk1ouUQMb713Q9z4uFKK+m3lRDu3Ocy6czwvaw=";
   };
 
   nativeBuildInputs = [
@@ -29,22 +29,15 @@ stdenv.mkDerivation rec {
     autoconf
     automake
     libtool
+    autoreconfHook
   ];
   buildInputs = [
-    fftw
-    fftwSinglePrec
+    fftwFloat
     alsa-lib
     libsndfile
     libpulseaudio
   ];
 
-  preConfigure = ''
-    aclocal \
-    && autoheader \
-    && automake --gnu --add-missing \
-    && autoconf
-  '';
-
   meta = {
     description = "General-purpose software audio FSK modem";
     longDescription = ''
@@ -56,8 +49,8 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.whence.com/minimodem/";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "minimodem";
   };
-}
+})
