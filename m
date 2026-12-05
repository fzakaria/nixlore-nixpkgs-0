From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mjpegtools: add pkgConfigModules / testMetaPkgConfig, use hash
Date: Sat, 05 Dec 2026 15:05:16 +0000
Message-ID: <597961.patch.fac7cb0a2185@nixpkgs.nixlore.dev>
In-Reply-To: <597961@nixpkgs.nixlore.dev>
References: <597961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597961/commits/fac7cb0a2185ce64982ddfbe5b85a3ade18652a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpegtools/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mj/mjpegtools/package.nix b/pkgs/by-name/mj/mjpegtools/package.nix
index 69801a2a1d73..1c83cc3bdfbc 100644
--- a/pkgs/by-name/mj/mjpegtools/package.nix
+++ b/pkgs/by-name/mj/mjpegtools/package.nix
@@ -11,6 +11,7 @@
   SDL,
   SDL_gfx,
   withMinimal ? true,
+  testers,
 }:
 
 # TODO:
@@ -24,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/mjpeg/mjpegtools-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-sYBTbX2ZYLBeACOhl7ANyxAJKaSaq3HRnVX0obIQ9Jo=";
+    hash = "sha256-sYBTbX2ZYLBeACOhl7ANyxAJKaSaq3HRnVX0obIQ9Jo=";
   };
 
   patches = [
@@ -76,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -84,5 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    pkgConfigModules = [ "mjpegtools" ];
   };
 })
