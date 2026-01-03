From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] xvidcore: fix MinGW import library naming
Date: Sat, 03 Jan 2026 16:07:43 +0000
Message-ID: <476638.patch.8056ed607ba1@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/8056ed607ba19bff666af67eaf446308a8ab015b
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MinGW, ffmpeg links with -lxvidcore and expects libxvidcore*.dll.a.

- Do not delete import libraries on MinGW
- Rename xvidcore.dll.a -> libxvidcore.dll.a (and likewise for the static lib)

Reference: MSYS2 mingw-w64-xvidcore packaging.
---
 pkgs/by-name/xv/xvidcore/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
index 05711bf2e003..230dca641cea 100644
--- a/pkgs/by-name/xv/xvidcore/package.nix
+++ b/pkgs/by-name/xv/xvidcore/package.nix
@@ -57,15 +57,23 @@ stdenv.mkDerivation (finalAttrs: {
       libtool
     ];
 
-  # Don't remove static libraries (e.g. 'libs/*.a') on darwin.  They're needed to
-  # compile ffmpeg (and perhaps other things).
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+  # Don't remove static/import libraries on darwin or MinGW.
+  # - Darwin: ffmpeg (and others) may need the static libs.
+  # - MinGW: the import library (*.dll.a) is required for linkers to resolve -lxvidcore.
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMinGW) ''
     rm $out/lib/*.a
   '';
 
   # Dependants of xvidcore don't know to look in bin for dependencies. Link them
   # in lib so other depedants of xvidcore can find the dlls.
   postFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
+    # MSYS2 renames these so -lxvidcore works (expects libxvidcore*).
+    if [[ -e "$out/lib/xvidcore.dll.a" && ! -e "$out/lib/libxvidcore.dll.a" ]]; then
+      mv "$out/lib/xvidcore.dll.a" "$out/lib/libxvidcore.dll.a"
+    fi
+    if [[ -e "$out/lib/xvidcore.a" && ! -e "$out/lib/libxvidcore.a" ]]; then
+      mv "$out/lib/xvidcore.a" "$out/lib/libxvidcore.a"
+    fi
     ln -s $out/bin/*.dll $out/lib
   '';
 
