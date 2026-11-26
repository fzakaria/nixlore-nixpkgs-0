From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvidcore: enable strictDeps, structuredAttrs, modernize
Date: Thu, 26 Nov 2026 10:10:18 +0000
Message-ID: <593534.patch.2b83f990f680@nixpkgs.nixlore.dev>
In-Reply-To: <593534@nixpkgs.nixlore.dev>
References: <593534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593534/commits/2b83f990f6809c1c3611c7e3d3df847980897f0c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvidcore/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
index 57e100c0b306..7ea9cc833c46 100644
--- a/pkgs/by-name/xv/xvidcore/package.nix
+++ b/pkgs/by-name/xv/xvidcore/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Undocumented darwin hack
-    substituteInPlace configure --replace "-no-cpp-precomp" ""
+    substituteInPlace configure --replace-fail "-no-cpp-precomp" ""
   '';
 
   configureFlags =
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
       libtool
     ];
 
+  strictDeps = true;
+
   # Don't remove static libraries (e.g. 'libs/*.a') on darwin.  They're needed to
   # compile ffmpeg (and perhaps other things).
   postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
@@ -69,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/*.dll $out/lib
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "MPEG-4 video codec for PC";
     homepage = "https://www.xvid.com/";
