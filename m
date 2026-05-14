From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrs: add darwin support
Date: Thu, 14 May 2026 22:36:09 +0000
Message-ID: <520232.patch.990d1466b08b@nixpkgs.nixlore.dev>
In-Reply-To: <520232@nixpkgs.nixlore.dev>
References: <520232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520232/commits/990d1466b08be8179f264b25491ccafc024288b0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrs/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lr/lrs/package.nix b/pkgs/by-name/lr/lrs/package.nix
index dc3efda1023d..e83b5df60712 100644
--- a/pkgs/by-name/lr/lrs/package.nix
+++ b/pkgs/by-name/lr/lrs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   gmp,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation {
@@ -19,7 +20,18 @@ stdenv.mkDerivation {
     ./fix-signal-handler-type.patch
   ];
 
-  buildInputs = [ gmp ];
+  # https://github.com/macports/macports-ports/blob/master/math/lrslib/Portfile
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile \
+      --replace-fail "-shared -Wl,-soname=" "-dynamiclib -install_name $out/lib/"
+  '';
+
+  buildInputs = [
+    gmp
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
 
   makeFlags = [
     "prefix=${placeholder "out"}"
@@ -30,7 +42,7 @@ stdenv.mkDerivation {
     description = "Implementation of the reverse search algorithm for vertex enumeration/convex hull problems";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     homepage = "http://cgm.cs.mcgill.ca/~avis/C/lrs.html";
   };
 }
