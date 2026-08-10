From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] tclPackages.itktcl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:23 +0000
Message-ID: <551143.patch.25217a737b6b@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/25217a737b6b81e4ccaab64ec0921116b9c535f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/it/itktcl/package.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix b/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
index b7c052f40b1d..2ff0a0bef3aa 100644
--- a/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/it/itktcl/package.nix
@@ -7,12 +7,12 @@
   incrtcl,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "itk-tcl";
   version = "4.1.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itk${version}.tar.gz";
+    url = "mirror://sourceforge/incrtcl/%5BIncr%20Tcl_Tk%5D-source/3.4/itk${finalAttrs.version}.tar.gz";
     hash = "sha256-2mRhmSIu/cTYyZWThjyNKHRC6lqGh/lUYNbp5yQxycc=";
   };
 
@@ -30,10 +30,10 @@ mkTclDerivation rec {
 
   postInstall = ''
     rmdir $out/bin
-    mv $out/lib/itk${version}/* $out/lib
-    ln -s libitk${version}${stdenv.hostPlatform.extensions.sharedLibrary} \
-      $out/lib/libitk${lib.versions.major version}${stdenv.hostPlatform.extensions.sharedLibrary}
-    rmdir $out/lib/itk${version}
+    mv $out/lib/itk${finalAttrs.version}/* $out/lib
+    ln -s libitk${finalAttrs.version}${stdenv.hostPlatform.extensions.sharedLibrary} \
+      $out/lib/libitk${lib.versions.major finalAttrs.version}${stdenv.hostPlatform.extensions.sharedLibrary}
+    rmdir $out/lib/itk${finalAttrs.version}
   '';
 
   outputs = [
@@ -49,4 +49,4 @@ mkTclDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
-}
+})
