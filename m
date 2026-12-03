From: "MUHAMMAD ALIF BIN MOHD HUSAINI" <102599991+EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msp430Newlib: fix infinite-recursion on cross-builds with pkgsCross
Date: Thu, 03 Dec 2026 02:15:16 +0000
Message-ID: <596889.patch.5a554812fad9@nixpkgs.nixlore.dev>
In-Reply-To: <596889@nixpkgs.nixlore.dev>
References: <596889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596889/commits/5a554812fad9706cc654ea697d28d3222d7ce243
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue with lndir using the wrong binary for msp430.
---
 pkgs/by-name/ms/msp430Newlib/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/msp430Newlib/package.nix b/pkgs/by-name/ms/msp430Newlib/package.nix
index 7c8b761585e2..7d1672f70b92 100644
--- a/pkgs/by-name/ms/msp430Newlib/package.nix
+++ b/pkgs/by-name/ms/msp430Newlib/package.nix
@@ -14,11 +14,15 @@ stdenvNoCC.mkDerivation {
   preferLocalBuild = true;
   allowSubstitutes = false;
 
+  # Fix problem where when used with pkgsCross.msp430.any-packges would
+  # fail because lndir would use msp430's lndir instead of native by builder
+  nativeBuildInputs = [ lndir ];
+
   buildCommand = ''
     mkdir $out
-    ${lndir}/bin/lndir -silent $newlib $out
-    ${lndir}/bin/lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
-    ${lndir}/bin/lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
+    lndir -silent $newlib $out
+    lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
+    lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
   '';
 
   passthru = {
