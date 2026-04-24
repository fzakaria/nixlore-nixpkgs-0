From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: fix signing on darwin
Date: Fri, 24 Apr 2026 23:28:04 +0000
Message-ID: <513225.patch.1e1b09b9e825@nixpkgs.nixlore.dev>
In-Reply-To: <513225@nixpkgs.nixlore.dev>
References: <513225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513225/commits/1e1b09b9e8254fed136626508876cef88da8303b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6310aff338aa..41bb1384b3a2 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -3,6 +3,7 @@
   config,
   stdenv,
   buildPackages,
+  darwin,
   removeReferencesTo,
   addDriverRunpath,
   pkg-config,
@@ -836,6 +837,7 @@ stdenv.mkDerivation (
       perl
       pkg-config
     ]
+    ++ optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ]
     ++ optionals stdenv.hostPlatform.isx86 [ nasm ]
     # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
     ++ optionals (lib.versionAtLeast version "6") [ texinfo ]
@@ -1044,6 +1046,11 @@ stdenv.mkDerivation (
         patchelf $lib/lib/libavcodec.so --add-needed libvulkan.so --add-rpath ${
           lib.makeLibraryPath [ vulkan-loader ]
         }
+      ''
+      # Re-sign binaries and libraries on Darwin to ensure valid and deterministic signatures
+      + optionalString stdenv.hostPlatform.isDarwin ''
+        find "$bin" -type f -executable -exec codesign -f -s - {} +
+        find "$lib" -name "*.dylib" -exec codesign -f -s - {} +
       '';
 
     enableParallelBuilding = true;
