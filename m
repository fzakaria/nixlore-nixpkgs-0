From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsamplerate: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 10:53:09 +0000
Message-ID: <593556.patch.060ef21942a8@nixpkgs.nixlore.dev>
In-Reply-To: <593556@nixpkgs.nixlore.dev>
References: <593556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593556/commits/060ef21942a88588ee658f44560f133c6c3e85b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsamplerate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
index 0e2d81483335..7150196d6348 100644
--- a/pkgs/by-name/li/libsamplerate/package.nix
+++ b/pkgs/by-name/li/libsamplerate/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libsndfile,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -37,5 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     # Linker is unhappy with the `.def` file.
     broken = stdenv.hostPlatform.isMinGW;
+    pkgConfigModules = [
+      "samplerate"
+    ];
   };
 })
