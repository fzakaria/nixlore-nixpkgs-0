From: "zeekisthename" <zeekisthename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 26.05 mate desktop fails to render .webp and .avif files in eye-of-mate
Date: Fri, 19 Jun 2026 16:17:06 +0000
Message-ID: <532493.c4753219066@nixpkgs.nixlore.dev>
In-Reply-To: <532493@nixpkgs.nixlore.dev>
References: <532493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532493#issuecomment-4753219066
X-GitHub-Login: zeekisthename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This output shows that Nixos has the capability to decode this type of .avif file, even though it errors in eye-of-mate with a BMFF parsing failure.   

It appears the .avif decoding is configured in too strict a mode as the command avifdec --no-strict indicates: 

avifdec --no-strict '/data/map.avif' /data/map.png
Decoding with codec 'dav1d' (4 worker threads), please wait...
Image decoded: /data/map.avif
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
