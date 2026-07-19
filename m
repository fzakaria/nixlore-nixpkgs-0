From: "zeekisthename" <zeekisthename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .avif gdk-pixbuf loader decode validation in strict mode generates eye-of-mate BMFF display error:
Date: Sun, 19 Jul 2026 22:30:21 +0000
Message-ID: <543639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543639
X-GitHub-Login: zeekisthename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same .avif file decodes when strict BMFF validation is disabled. 
The same file is rejected by libheif when strict BMFF validation is enabled

``nix shell nixpkgs#libheif -c avifdec /data/map.avif /data/map.png
Decoding with codec 'dav1d' (4 worker threads), please wait...
ERROR: Failed to parse image: BMFF parsing failed
Diagnostics:
 * [Strict] Item ID 1 of type 'av01' is missing mandatory pixi property

avifdec --no-strict /data/map.avif /data/map.png
Decoding with codec 'dav1d' (4 worker threads), please wait...
Image decoded: /media/Data/read/map.avif
 * Resolution     : 634x386
 * Bit Depth      : 8
 * Format         : YUV420
 * Chroma Sam. Pos: 0
 * Alpha          : Absent
 * Range          : Full
 * Color Primaries: 2
 * Transfer Char. : 2
 * Matrix Coeffs. : 6
 * ICC Profile    : Absent
 * XMP Metadata   : Absent
 * Exif Metadata  : Absent
 * Transformations: None
 * Progressive    : Unavailable
 * Gain map       : Absent
 * 1 timescales per second, 1.00 seconds (1 timescales), 1 frame
 * Frame:
   * Decoded frame [0] [pts 0.00 (0 timescales)] [duration 1.00 (1 timescales)] [634x386]
Wrote PNG: /data/map.png

heif-info appears to recognizes the container

heif-info '/data/map.avif' 
MIME type: image/avif
main brand: avif
compatible brands: avif, mif1

image: 634x386 (id=1), primary
  colorspace: YCbCr, 4:2:0
  bit depth: 8
  color profile: nclx
  alpha channel: no 
  depth channel: no
metadata:
  none
transformations:
  none
region annotations:
  none
text items:
  none
properties:
none
MIME items:

FFmpeg decodes the file

Environment:
- NixOS 26.05 (Yarara)
- nixpkgs: 293d6abedf04
- x86_64-linux
- libavif 1.4.1
- libheif 1.23.1
- dav1d 1.5.3
- gdk-pixbuf 2.44.6
- Eye of MATE (eom)

avifdec --version
Version: 1.4.1 (dav1d [dec]:1.5.3, aom [enc/dec]:3.12.1)
libyuv : available (1908)

eom --version
Eye of MATE Image Viewer 1.28.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543639
