From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndi: add ffmpeg to rpath and fixup patchelf script
Date: Mon, 17 Nov 2025 21:30:14 +0000
Message-ID: <462704.patch.ea969a5ade68@nixpkgs.nixlore.dev>
In-Reply-To: <462704@nixpkgs.nixlore.dev>
References: <462704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462704/commits/ea969a5ade68748e063c550cbec45e5d63e51b5c
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndi-6/package.nix | 30 +++++++++++++++---------------
 pkgs/by-name/nd/ndi/package.nix   | 25 +++++++++++++------------
 2 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
index 4e1c0a2109c9..da767ccc7b35 100644
--- a/pkgs/by-name/nd/ndi-6/package.nix
+++ b/pkgs/by-name/nd/ndi-6/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   avahi,
+  ffmpeg_7,
   obs-studio-plugins,
 }:
 
@@ -29,8 +30,6 @@ stdenv.mkDerivation rec {
     hash = versionJSON.hash;
   };
 
-  buildInputs = [ avahi ];
-
   unpackPhase = ''
     unpackFile $src
     echo y | ./${installerName}.sh
@@ -38,27 +37,28 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir $out
+    mkdir -p $out $out/share/doc/ndi-6
     mv bin/${ndiPlatform} $out/bin
+    mv lib/${ndiPlatform} $out/lib
+    # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
+    ln -s $out/lib/libndi.so $out/bin/libndi.so.5
+    mv include examples $out/
+    mv licenses $out/share/doc/ndi-6/licenses
+    mv documentation/* $out/share/doc/ndi-6/
+  '';
+
+  dontPatchELF = true;
+
+  fixupPhase = ''
     for i in $out/bin/*; do
       if [ -L "$i" ]; then continue; fi
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
-    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-record
-    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-free-audio
-    mv lib/${ndiPlatform} $out/lib
     for i in $out/lib/*; do
       if [ -L "$i" ]; then continue; fi
-      patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
-    rm $out/bin/libndi.so.${majorVersion}
-    ln -s $out/lib/libndi.so $out/bin/libndi.so.${majorVersion}
-    # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
-    ln -s $out/lib/libndi.so $out/bin/libndi.so.5
-    mv include examples $out/
-    mkdir -p $out/share/doc/ndi-6
-    mv licenses $out/share/doc/ndi-6/licenses
-    mv documentation/* $out/share/doc/ndi-6/
   '';
 
   # Stripping breaks ndi-record.
diff --git a/pkgs/by-name/nd/ndi/package.nix b/pkgs/by-name/nd/ndi/package.nix
index d04a95769779..81d6381e45f8 100644
--- a/pkgs/by-name/nd/ndi/package.nix
+++ b/pkgs/by-name/nd/ndi/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   avahi,
+  ffmpeg_4,
   obs-studio-plugins,
 }:
 
@@ -32,8 +33,6 @@ stdenv.mkDerivation rec {
     hash = versionJSON.hash;
   };
 
-  buildInputs = [ avahi ];
-
   unpackPhase = ''
     unpackFile $src
     echo y | ./${installerName}.sh
@@ -41,24 +40,26 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir $out
+    mkdir -p $out $out/share/doc/${pname}-${version}
     mv bin/${ndiPlatform} $out/bin
+    mv lib/${ndiPlatform} $out/lib
+    mv include examples $out/
+    mv licenses $out/share/doc/${pname}-${version}/licenses
+    mv documentation/* $out/share/doc/${pname}-${version}/
+  '';
+
+  dontPatchELF = true;
+
+  fixupPhase = ''
     for i in $out/bin/*; do
       if [ -L "$i" ]; then continue; fi
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_4.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
-    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-record
-    mv lib/${ndiPlatform} $out/lib
     for i in $out/lib/*; do
       if [ -L "$i" ]; then continue; fi
-      patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_4.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
-    rm $out/bin/libndi.so.${majorVersion}
-    ln -s $out/lib/libndi.so.${version} $out/bin/libndi.so.${majorVersion}
-    mv include examples $out/
-    mkdir -p $out/share/doc/${pname}-${version}
-    mv licenses $out/share/doc/${pname}-${version}/licenses
-    mv documentation/* $out/share/doc/${pname}-${version}/
   '';
 
   # Stripping breaks ndi-record.
