From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvdpau: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:52:36 +0000
Message-ID: <595714.patch.e1fba5b6e520@nixpkgs.nixlore.dev>
In-Reply-To: <595714@nixpkgs.nixlore.dev>
References: <595714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595714/commits/e1fba5b6e52021a0e87071b305bb26ffa7211437
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libvdpau/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvdpau/package.nix b/pkgs/by-name/li/libvdpau/package.nix
index 5942fc8ddc46..d3e8346542ad 100644
--- a/pkgs/by-name/li/libvdpau/package.nix
+++ b/pkgs/by-name/li/libvdpau/package.nix
@@ -9,6 +9,7 @@
   mesa,
   meson,
   ninja,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/vdpau/libvdpau/-/archive/${finalAttrs.version}/libvdpau-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-pdUKQrjCiP68BxUatkOsjeBqGERpZcckH4m06BCCGRM=";
+    hash = "sha256-pdUKQrjCiP68BxUatkOsjeBqGERpZcckH4m06BCCGRM=";
   };
   patches = [ ./tracing.patch ];
 
@@ -52,10 +53,16 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf $out/lib/libvdpau.so --add-rpath $out/lib
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/VDPAU/";
     description = "Library to use the Video Decode and Presentation API for Unix (VDPAU)";
     license = lib.licenses.mit; # expat version
+    pkgConfigModules = [ "vdpau" ];
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.vcunat ];
   };
