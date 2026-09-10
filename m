From: "blutch112" <vincent.lefebvre59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi: remove redundant rpath patch for qt5/qt6 shims
Date: Thu, 10 Sep 2026 17:47:00 +0000
Message-ID: <561963.patch.4495d4bf33f0@nixpkgs.nixlore.dev>
In-Reply-To: <561963@nixpkgs.nixlore.dev>
References: <561963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561963/commits/4495d4bf33f0061a0ed2dc0a7c02877832340612
X-GitHub-Login: blutch112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out/opt/vivaldi is already included in LD_LIBRARY_PATH via
wrapProgram, making the explicit patchelf --set-rpath call for
libqt5_shim.so and libqt6_shim.so redundant.

Verified by extracting the wrapper's LD_LIBRARY_PATH and confirming
via ldd that libqt6_shim.so resolves all its Qt6 dependencies
correctly through LD_LIBRARY_PATH alone, without any rpath set on
the library itself.
---
 pkgs/by-name/vi/vivaldi/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f4c1c09195fb..34ee0256222e 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -172,10 +172,6 @@ stdenv.mkDerivation rec {
         --set-rpath "${libPath}" \
         opt/vivaldi/$f
     done
-
-    for f in libqt5_shim.so libqt6_shim.so; do
-      patchelf --set-rpath "${libPath}" opt/vivaldi/$f
-    done
   ''
   + lib.optionalString proprietaryCodecs ''
     ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/vivaldi/libffmpeg.so.''${version%\.*\.*}
