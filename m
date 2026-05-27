From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/43] arena: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:26 +0000
Message-ID: <524874.patch.312d2d0112ae@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/312d2d0112ae21dbf11e7af45ea98f8ec70faf68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arena/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
index 5c4cbac0783d..81cdb7bdc81d 100644
--- a/pkgs/by-name/ar/arena/package.nix
+++ b/pkgs/by-name/ar/arena/package.nix
@@ -22,13 +22,13 @@ let
   libDir = "lib64";
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "arena";
   version = "3.10-beta";
 
   src = fetchurl {
     url = "http://www.playwitharena.de/downloads/arenalinux_64bit_${
-      lib.replaceStrings [ "-" ] [ "" ] version
+      lib.replaceStrings [ "-" ] [ "" ] finalAttrs.version
     }.tar.gz";
     sha256 = "1pzb9sg4lzbbi4gbldvlb85p8xyl9xnplxwyb9pkk2mwzvvxkf0d";
   };
@@ -48,19 +48,19 @@ stdenv.mkDerivation rec {
   unpackPhase = ''
     # This is is a tar bomb, i.e. it extract a dozen files and directories to
     # the top-level, so we must create a sub-directory first.
-    mkdir -p $out/lib/${pname}-${version}
-    tar -C $out/lib/${pname}-${version} -xf ${src}
+    mkdir -p $out/lib/arena-${finalAttrs.version}
+    tar -C $out/lib/arena-${finalAttrs.version} -xf ${finalAttrs.src}
 
     # Remove executable bits from data files. This matters for the find command
     # we'll use below to find all bundled engines.
-    chmod -x $out/lib/${pname}-${version}/Engines/*/*.{txt,bin,bmp,zip}
+    chmod -x $out/lib/arena-${finalAttrs.version}/Engines/*/*.{txt,bin,bmp,zip}
   '';
 
   buildPhase = ''
     # Arena has (at least) two executables plus a couple of bundled chess
     # engines that we need to patch.
     exes=( $(find $out -name '*x86_64_linux')
-           $(find $out/lib/${pname}-${version}/Engines -type f -perm /u+x)
+           $(find $out/lib/arena-${finalAttrs.version}/Engines -type f -perm /u+x)
          )
     for i in "''${exes[@]}"; do
       # Arminius is statically linked.
@@ -68,14 +68,14 @@ stdenv.mkDerivation rec {
       echo Fixing interpreter and rpath paths in $i ...
       patchelf                                                                                   \
         --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)"                                \
-        --set-rpath ${makeLibraryPath buildInputs}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir}  \
+        --set-rpath ${makeLibraryPath finalAttrs.buildInputs}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir}  \
         $i
     done
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    ln -s $out/lib/${pname}-${version}/Arena_x86_64_linux $out/bin/arena
+    ln -s $out/lib/arena-${finalAttrs.version}/Arena_x86_64_linux $out/bin/arena
   '';
 
   dontStrip = true;
@@ -95,4 +95,4 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
   };
 
-}
+})
