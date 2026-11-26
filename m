From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speexdsp: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 17:27:32 +0000
Message-ID: <593732.patch.d4ec6d5b4a67@nixpkgs.nixlore.dev>
In-Reply-To: <593732@nixpkgs.nixlore.dev>
References: <593732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593732/commits/d4ec6d5b4a6723d274f7d3e6d5d63edd3cf20306
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speexdsp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
index e86ca40b56df..241ae821f37e 100644
--- a/pkgs/development/libraries/speexdsp/default.nix
+++ b/pkgs/development/libraries/speexdsp/default.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pkg-config,
   fftw,
+  testers,
   withFftw3 ? (!stdenv.hostPlatform.isMinGW),
 }:
 
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals withFftw3 [ "--with-fft=gpl-fftw3" ]
     ++ lib.optional stdenv.hostPlatform.isAarch64 "--disable-neon";
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -45,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open Source/Free Software patent-free audio compression format designed for speech";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    pkgConfigModules = [ "speexdsp" ];
   };
 })
