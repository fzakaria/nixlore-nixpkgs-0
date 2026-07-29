From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: use bundled libffmpeg.so instead of nixpkgs ffmpeg
Date: Wed, 29 Jul 2026 16:16:20 +0000
Message-ID: <547133.patch.a0fe6684f181@nixpkgs.nixlore.dev>
In-Reply-To: <547133@nixpkgs.nixlore.dev>
References: <547133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547133/commits/a0fe6684f1817ab559beec2d1daffa0905501f64
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS-provided ffmpeg can have symbol mismatches with Vivaldi's
internal expectations, e.g.:

  symbol lookup error: vivaldi-bin: undefined symbol:
  av_dynamic_hdr_smpte2094_app5_to_t35

Remove ffmpeg from buildInputs and fix the rpath so that Vivaldi's
bundled libffmpeg.so (in opt/vivaldi/) is correctly found by the
dynamic linker, instead of the system one.

Fix: 542284
(cherry picked from commit 3ab68ce9e32e056c2107887e046128cf7bc480e0)
---
 pkgs/by-name/vi/vivaldi/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 66f5ac76805c..1e1a18fb1ef3 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -23,7 +23,6 @@
   dbus,
   cups,
   libexif,
-  ffmpeg,
   systemd,
   libva,
   libGL,
@@ -131,7 +130,6 @@ stdenv.mkDerivation rec {
     gtk3
     gdk-pixbuf
     libexif
-    ffmpeg
     systemd
     libva
     qt6.qtbase
@@ -163,7 +161,7 @@ stdenv.mkDerivation rec {
     + lib.optionalString (stdenv.hostPlatform.is64bit) (
       ":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs
     )
-    + ":$out/opt/vivaldi/lib";
+    + ":$out/opt/vivaldi";
 
   buildPhase = ''
     runHook preBuild
