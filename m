From: "blutch112" <vincent.lefebvre59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi: remove redundant rpath patch for qt5/qt6 shims
Date: Sun, 13 Sep 2026 14:05:22 +0000
Message-ID: <562895.patch.68e8cce2f5d7@nixpkgs.nixlore.dev>
In-Reply-To: <562895@nixpkgs.nixlore.dev>
References: <562895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562895/commits/68e8cce2f5d7df81fab6668572b35e3c712fb314
X-GitHub-Login: nixpkgs-ci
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

(cherry picked from commit 4495d4bf33f0061a0ed2dc0a7c02877832340612)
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
