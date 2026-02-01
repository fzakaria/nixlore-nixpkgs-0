From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] nexuiz: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:22 +0000
Message-ID: <486055.patch.4c90b2c97936@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/4c90b2c9793614174d7fe0cff3baed3c39a13d4b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexuiz/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ne/nexuiz/package.nix b/pkgs/by-name/ne/nexuiz/package.nix
index 33a11b640692..6fce3a3358f5 100644
--- a/pkgs/by-name/ne/nexuiz/package.nix
+++ b/pkgs/by-name/ne/nexuiz/package.nix
@@ -66,16 +66,16 @@ stdenv.mkDerivation {
     cd ../../
   '';
 
-  NIX_LDFLAGS = ''
-    -rpath ${zlib.out}/lib
-    -rpath ${curl.out}/lib
-    -rpath ${libjpeg.out}/lib
-    -rpath ${libpng.out}/lib
-    -rpath ${libvorbis.out}/lib
-    -rpath ${libtheora.out}/lib
-    -rpath ${libogg.out}/lib
-    -rpath ${libmodplug.out}/lib
-  '';
+  env.NIX_LDFLAGS = toString [
+    "-rpath ${zlib.out}/lib"
+    "-rpath ${curl.out}/lib"
+    "-rpath ${libjpeg.out}/lib"
+    "-rpath ${libpng.out}/lib"
+    "-rpath ${libvorbis.out}/lib"
+    "-rpath ${libtheora.out}/lib"
+    "-rpath ${libogg.out}/lib"
+    "-rpath ${libmodplug.out}/lib"
+  ];
 
   buildPhase = ''
     cd sources/darkplaces/
