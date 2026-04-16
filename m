From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] olive-editor: don't require patched openimageio
Date: Thu, 16 Apr 2026 16:05:37 +0000
Message-ID: <510648.patch.d60a4f613b33@nixpkgs.nixlore.dev>
In-Reply-To: <510648@nixpkgs.nixlore.dev>
References: <510648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510648/commits/d60a4f613b33dd8c45e72bfc1f00d062ae9edeb8
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../olive-editor-openimageio-3.x-compat.patch | 42 +++++++++++++++++++
 pkgs/by-name/ol/olive-editor/package.nix      | 22 ++--------
 2 files changed, 46 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/ol/olive-editor/olive-editor-openimageio-3.x-compat.patch

diff --git a/pkgs/by-name/ol/olive-editor/olive-editor-openimageio-3.x-compat.patch b/pkgs/by-name/ol/olive-editor/olive-editor-openimageio-3.x-compat.patch
new file mode 100644
index 000000000000..07e57f3e7ac2
--- /dev/null
+++ b/pkgs/by-name/ol/olive-editor/olive-editor-openimageio-3.x-compat.patch
@@ -0,0 +1,42 @@
+Fix build with OpenImageIO 3.x and Qt 6.10.
+
+In OIIO 3.x, read_image() now requires explicit subimage, miplevel,
+chbegin, and chend parameters before the pixel format argument.
+
+In Qt 6.10, QString::arg() no longer accepts scoped enum values
+implicitly; an explicit cast to int is required.
+
+diff --git a/app/codec/oiio/oiiodecoder.cpp b/app/codec/oiio/oiiodecoder.cpp
+--- a/app/codec/oiio/oiiodecoder.cpp
++++ b/app/codec/oiio/oiiodecoder.cpp
+@@ -134,10 +134,14 @@ TexturePtr OIIODecoder::RetrieveVideoInternal(const RetrieveVideoParams &p)
+
+     if (p.divider == 1) {
+       // Just upload straight to the buffer
+-      image_->read_image(oiio_pix_fmt_, buffer_.data(), OIIO::AutoStride, buffer_.linesize_bytes());
++      image_->read_image(image_->current_subimage(), image_->current_miplevel(),
++                         0, image_->spec().nchannels, oiio_pix_fmt_,
++                         buffer_.data(), OIIO::AutoStride, buffer_.linesize_bytes(), OIIO::AutoStride);
+     } else {
+       OIIO::ImageBuf buf(image_->spec());
+-      image_->read_image(image_->spec().format, buf.localpixels(), buf.pixel_stride(), buf.scanline_stride(), buf.z_stride());
++      image_->read_image(image_->current_subimage(), image_->current_miplevel(),
++                         0, image_->spec().nchannels, image_->spec().format,
++                         buf.localpixels(), buf.pixel_stride(), buf.scanline_stride(), buf.z_stride());
+
+       // Roughly downsample image for divider (for some reason OIIO::ImageBufAlgo::resample failed here)
+       int px_sz = vp.GetBytesPerPixel();
+diff --git a/app/render/videoparams.cpp b/app/render/videoparams.cpp
+--- a/app/render/videoparams.cpp
++++ b/app/render/videoparams.cpp
+@@ -229,2 +229,2 @@
+-  return QCoreApplication::translate("VideoParams", "Unknown (0x%1)").arg(format, 0, 16);
++  return QCoreApplication::translate("VideoParams", "Unknown (0x%1)").arg(static_cast<int>(format), 0, 16);
+ }
+diff --git a/app/ui/humanstrings.cpp b/app/ui/humanstrings.cpp
+--- a/app/ui/humanstrings.cpp
++++ b/app/ui/humanstrings.cpp
+@@ -63,2 +63,2 @@
+-  return QCoreApplication::translate("AudioParams", "Unknown (0x%1)").arg(f, 1, 16);
++  return QCoreApplication::translate("AudioParams", "Unknown (0x%1)").arg(static_cast<int>(f), 1, 16);
+ }
diff --git a/pkgs/by-name/ol/olive-editor/package.nix b/pkgs/by-name/ol/olive-editor/package.nix
index 358c12c8da10..dc41787f6d96 100644
--- a/pkgs/by-name/ol/olive-editor/package.nix
+++ b/pkgs/by-name/ol/olive-editor/package.nix
@@ -14,26 +14,8 @@
   portaudio,
   imath,
   qt6,
-  fmt_10,
 }:
 
-let
-  # https://github.com/olive-editor/olive/issues/2284
-  # we patch support for 2.3+, but 2.5 fails
-  openimageio' = (openimageio.override { fmt = fmt_10; }).overrideAttrs (old: rec {
-    version = "2.4.15.0";
-    src = (
-      old.src.override {
-        tag = "v${version}";
-        hash = "sha256-I2/JPmUBDb0bw7qbSZcAkYHB2q2Uo7En7ZurMwWhg/M=";
-      }
-    );
-
-    # robin-map headers require c++17
-    cmakeFlags = (old.cmakeFlags or [ ]) ++ [ (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17") ];
-  });
-in
-
 stdenv.mkDerivation {
   pname = "olive-editor";
   version = "0.1.2-unstable-2023-06-12";
@@ -62,6 +44,10 @@ stdenv.mkDerivation {
     # https://github.com/KDAB/KDDockWidgets/pull/615
     # https://github.com/KDAB/KDDockWidgets/commit/f2b50fff29bd4b49acdfed3ed8fc42eb0a502032
     ./olive-editor-kddockwidgets-fix-build-with-qt-6_10.patch
+
+    # Fix build with OpenImageIO 3.x: read_image() now requires explicit
+    # subimage, miplevel, chbegin, and chend arguments.
+    ./olive-editor-openimageio-3.x-compat.patch
   ];
 
   # https://github.com/olive-editor/olive/issues/2200
