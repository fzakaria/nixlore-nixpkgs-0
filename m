From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 22:05:00 +0000
Message-ID: <571979.rc4239366118@nixpkgs.nixlore.dev>
In-Reply-To: <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239366118
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -56,16 +57,36 @@ check_hidpi_image_set() {
> [...]
> +    local dpi_x_num=$(@cut@ -d/ -f1 <<< $dpi_x)
> +    local dpi_x_dem=$(@cut@ -d/ -f2 <<< $dpi_x)
> +
> +    local dpi_y=$4
> +    local dpi_y_num=$(@cut@ -d/ -f1 <<< $dpi_y)
> +    local dpi_y_dem=$(@cut@ -d/ -f2 <<< $dpi_y)
> +
> +    @exiftool@ -q -overwrite_original \

Another change that makes sense but actually a regression: `exiftool` doesn't support BigTIFF.

1) Make one:
```python
#!/usr/bin/env python3
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

tool = sys.argv[1] if len(sys.argv) > 1 else "tiffutil"

with tempfile.TemporaryDirectory(prefix="bigtiff-repro-") as directory:
    source = Path(directory) / "input.tiff"
    output = Path(directory) / "output.tiff"

    # One black pixel, uncompressed grayscale, 72 DPI in both directions.
    # BigTIFF has a 16-byte header and 20-byte directory entries.
    tags = [
        (256, 4, 1),       # ImageWidth
        (257, 4, 1),       # ImageLength
        (258, 3, 8),       # BitsPerSample
        (259, 3, 1),       # Compression: none
        (262, 3, 1),       # PhotometricInterpretation: black is zero
        (273, 16, 0),      # StripOffsets, filled below
        (277, 3, 1),       # SamplesPerPixel
        (278, 4, 1),       # RowsPerStrip
        (279, 16, 1),      # StripByteCounts
        (282, 5, 72 | (1 << 32)),  # XResolution: inline rational 72/1
        (283, 5, 72 | (1 << 32)),  # YResolution: inline rational 72/1
        (284, 3, 1),       # PlanarConfiguration
        (296, 3, 2),       # ResolutionUnit: inches
    ]
    pixel_offset = 16 + 8 + 20 * len(tags) + 8
    data = struct.pack("<2sHHHQ", b"II", 43, 8, 0, 16)
    data += struct.pack("<Q", len(tags))
    for tag, kind, value in tags:
        data += struct.pack("<HHQQ", tag, kind, 1, pixel_offset if tag == 273 else value)
    data += struct.pack("<Q", 0) + b"\x00"
    source.write_bytes(data)

    result = subprocess.run([tool, "-cat", str(source), "-out", str(output)])
    print(f"exit status: {result.returncode}")
    sys.exit(result.returncode)
```
2) Run with Apple tiffutil and ours:
```shell
> python3 /tmp/repro-bigtiff.py /usr/bin/tiffutil
1 image written to /var/folders/36/97s55mw54fzb0bw3r2w44h9r0000gn/T/bigtiff-repro-kcxrnf55/output.tiff.
exit status: 0
```
```shell
>  python3 /tmp/repro-bigtiff.py /tmp/pr571979-review-tools/bin/tiffutil
1 image written to /var/folders/36/97s55mw54fzb0bw3r2w44h9r0000gn/T/bigtiff-repro-rv681411/output.tiff.
Error: ExifTool does not support writing of BigTIFF images - /var/folders/36/97s55mw54fzb0bw3r2w44h9r0000gn/T/bigtiff-repro-rv681411/output.tiff
exit status: 1
```
---

We probably need test cases for BigTIFF too...
