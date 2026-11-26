From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speex: use finalAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 17:22:47 +0000
Message-ID: <593729.patch.75a438c2b43a@nixpkgs.nixlore.dev>
In-Reply-To: <593729@nixpkgs.nixlore.dev>
References: <593729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593729/commits/75a438c2b43ad81daa692a7c1c446025f9b3f2b9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speex/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index b8102b7f2d83..91ba065e6d7a 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -6,15 +6,16 @@
   pkg-config,
   fftw,
   speexdsp,
+  testers,
   withFft ? !stdenv.hostPlatform.isMinGW,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "speex";
   version = "1.2.1";
 
   src = fetchurl {
-    url = "https://downloads.us.xiph.org/releases/speex/speex-${version}.tar.gz";
+    url = "https://downloads.us.xiph.org/releases/speex/speex-${finalAttrs.version}.tar.gz";
     hash = "sha256-S0TU8rOKNwotmKeDKf78VqDPk9HBvnACkhe6rmYo/uo=";
   };
 
@@ -43,6 +44,8 @@ stdenv.mkDerivation rec {
     "--with-fft=gpl-fftw3"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -50,5 +53,6 @@ stdenv.mkDerivation rec {
     description = "Open Source/Free Software patent-free audio compression format designed for speech";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    pkgConfigModules = [ "speex" ];
   };
-}
+})
