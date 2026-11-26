From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libvorbis: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 21:40:25 +0000
Message-ID: <593863.patch.1dea284b33d9@nixpkgs.nixlore.dev>
In-Reply-To: <593863@nixpkgs.nixlore.dev>
References: <593863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593863/commits/1dea284b33d98c92573c6c722d48d1d842ad64c9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvorbis/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libvorbis/package.nix b/pkgs/by-name/li/libvorbis/package.nix
index 6dde6f776811..926212750460 100644
--- a/pkgs/by-name/li/libvorbis/package.nix
+++ b/pkgs/by-name/li/libvorbis/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libogg,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed s/\-mno\-ieee\-fp// -i {configure,configure.ac}
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -41,5 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xiph.org/vorbis/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "vorbis"
+      "vorbisfile"
+      "vorbisenc"
+    ];
   };
 })
