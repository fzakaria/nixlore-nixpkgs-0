From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] djgpp_i586: use finalAttrs
Date: Fri, 20 Mar 2026 23:32:50 +0000
Message-ID: <501790.patch.e6666d1c36e5@nixpkgs.nixlore.dev>
In-Reply-To: <501790@nixpkgs.nixlore.dev>
References: <501790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501790/commits/e6666d1c36e55fb7de638364bdaf569eeab40618
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djgpp_i586/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dj/djgpp_i586/package.nix b/pkgs/by-name/dj/djgpp_i586/package.nix
index 4c85860603f9..06732e2ab1ac 100644
--- a/pkgs/by-name/dj/djgpp_i586/package.nix
+++ b/pkgs/by-name/dj/djgpp_i586/package.nix
@@ -23,14 +23,14 @@ assert lib.elem targetArchitecture [
   "i586"
   "i686"
 ];
-gcc14Stdenv.mkDerivation rec {
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "djgpp";
   version = s.gccVersion;
   src = s.src;
 
   patchPhase = ''
     runHook prePatch
-    for f in "build-djgpp.sh" "script/${version}" "setenv/copyfile.sh"; do
+    for f in "build-djgpp.sh" "script/${finalAttrs.version}" "setenv/copyfile.sh"; do
       substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
     done
   ''
@@ -39,8 +39,8 @@ gcc14Stdenv.mkDerivation rec {
   # to patch after it extracts
 
   + lib.optionalString (targetArchitecture == "i686") ''
-    sed -i 's/i586/i686/g' setenv/setenv script/${version}
-    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${version}
+    sed -i 's/i586/i686/g' setenv/setenv script/${finalAttrs.version}
+    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${finalAttrs.version}
   ''
   + ''
     runHook postPatch
@@ -84,7 +84,7 @@ gcc14Stdenv.mkDerivation rec {
     ln -s "${s.mpc}"        "${s.mpc.name}"
     ln -s "${s.mpfr}"       "${s.mpfr.name}"
     popd
-    DJGPP_PREFIX=$out ./build-djgpp.sh ${version}
+    DJGPP_PREFIX=$out ./build-djgpp.sh ${finalAttrs.version}
     runHook postBuild
   '';
 
@@ -105,4 +105,4 @@ gcc14Stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ hughobrien ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
