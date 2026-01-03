From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] libsamplerate: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:50 +0000
Message-ID: <476638.patch.f83f8bd045ff@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/f83f8bd045ff6cbfd3e5670154cf7a54742c9b4c
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shared-library build is currently broken on MinGW due to .def/DLL export handling.

Build static-only on MinGW (disable shared, enable static) and drop the MinGW broken gate.

Reference: MSYS2 mingw-w64-libsamplerate packaging.
---
 pkgs/by-name/li/libsamplerate/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
index 59b9a27d13aa..e225f0d02ab8 100644
--- a/pkgs/by-name/li/libsamplerate/package.nix
+++ b/pkgs/by-name/li/libsamplerate/package.nix
@@ -18,7 +18,15 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsndfile ];
 
-  configureFlags = [ "--disable-fftw" ];
+  # MSYS2 ships mingw-w64-libsamplerate. The existing shared-library build in
+  # nixpkgs trips over MinGW-specific DLL export/.def handling; keep it simple
+  # for cross builds by producing a static library on MinGW.
+  configureFlags =
+    [ "--disable-fftw" ]
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      "--disable-shared"
+      "--enable-static"
+    ];
 
   outputs = [
     "dev"
@@ -31,7 +39,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ lovek323 ];
     platforms = lib.platforms.all;
-    # Linker is unhappy with the `.def` file.
-    broken = stdenv.hostPlatform.isMinGW;
+    broken = false;
   };
 }
