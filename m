From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] libao: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 09 Nov 2026 16:53:31 +0000
Message-ID: <585575.patch.92bd465353e0@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/92bd465353e0bfa9084b2863fc00acd2ffe3be20
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libao/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
index e45a69686a33..349a74bb20f8 100644
--- a/pkgs/by-name/li/libao/package.nix
+++ b/pkgs/by-name/li/libao/package.nix
@@ -9,6 +9,7 @@
   alsa-lib,
   libcap,
   usePulseAudio ? lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     longDescription = ''
       Libao is Xiph.org's cross-platform audio library that allows
@@ -72,5 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    pkgConfigModules = [ "ao" ];
   };
 })
