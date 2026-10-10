From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 21:55:39 +0000
Message-ID: <571979.rc4239341337@nixpkgs.nixlore.dev>
In-Reply-To: <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239341337
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
> @@ -6,7 +6,7 @@ atf_test_case none_writes_out_tiff_with_no_compression
>  none_writes_out_tiff_with_no_compression_body() {
>      expected_message="1 image written to out.tiff.\n"
>      atf_check -s exit:0 -o inline:"$expected_message" tiffutil -none "$(atf_get_srcdir)/data/input-test-file.tiff"
> -    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-none.tiff" cat out.tiff
> +    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-compression-none.tiff" out.tiff

Do we *have* to switch?

---

It makes sense _semantically_, but my clanker insists that the [tool](https://gitlab.com/libtiff/libtiff/-/blob/master/tools/tiffcmp.c) is fundamentally broken: it doesn't catch a lot of legit differences between TIFF files. (It's probably buggy.)

---

Here's a repro script demonstrating that `tiffcmp` misses differences in tags and can even miss differences in pixels:
```python
#!/usr/bin/env python3
"""Demonstrate tiffcmp returning success for unequal TIFF files."""

import shutil
import struct
import subprocess
import tempfile
from pathlib import Path


def write_tiff(path, *, pixel=0, dpi=72):
    # A one-pixel, uncompressed, grayscale TIFF. Only standard-library code.
    tags = [
        (256, 4, 1),  # ImageWidth
        (257, 4, 1),  # ImageLength
        (258, 3, 8),  # BitsPerSample
        (259, 3, 1),  # Compression: none
        (262, 3, 1),  # PhotometricInterpretation: black is zero
        (273, 4, 0),  # StripOffsets, filled below
        (277, 3, 1),  # SamplesPerPixel
        (278, 4, 1),  # RowsPerStrip
        (279, 4, 1),  # StripByteCounts
        (282, 5, 0),  # XResolution, filled below
        (283, 5, 0),  # YResolution, filled below
        (284, 3, 1),  # PlanarConfiguration
        (296, 3, 2),  # ResolutionUnit: inches
    ]

    # Header, directory entry count, directory entries, next-directory pointer.
    rational_offset = 8 + 2 + 12 * len(tags) + 4
    offsets = {273: rational_offset + 16, 282: rational_offset, 283: rational_offset + 8}

    data = struct.pack("<2sHIH", b"II", 42, 8, len(tags))
    for tag, kind, value in tags:
        data += struct.pack("<HHII", tag, kind, 1, offsets.get(tag, value))

    data += struct.pack("<I", 0)
    data += struct.pack("<IIII", dpi, 1, 72, 1)
    data += bytes([pixel])
    path.write_bytes(data)


def main():
    tool = shutil.which("tiffcmp")
    if tool is None:
        raise SystemExit("Put tiffcmp on PATH first.")

    print(f"Executable: {tool}", flush=True)

    with tempfile.TemporaryDirectory(prefix="tiffcmp-repro-") as directory:
        root = Path(directory)
        baseline = root / "baseline.tiff"
        write_tiff(baseline)

        cases = [
            ("identical", 0, 72, 0),
            ("pixel differs", 255, 72, 1),
            ("DPI differs", 0, 144, 1),
            ("pixel AND DPI differ", 255, 144, 1),
        ]

        failures = 0
        for label, pixel, dpi, expected in cases:
            other = root / "comparison.tiff"
            write_tiff(other, pixel=pixel, dpi=dpi)
            result = subprocess.run(
                [tool, str(baseline), str(other)],
                capture_output=True,
                text=True,
                check=False,
            )

            matches = result.returncode == expected
            verdict = "PASS" if matches else "FAIL"
            print(f"{verdict}: {label}: expected exit {expected}, got {result.returncode}")
            for stream in (result.stdout, result.stderr):
                for line in stream.splitlines():
                    print(f"    {line}")

            if not matches:
                failures += 1

    raise SystemExit(1 if failures else 0)


if __name__ == "__main__":
    main()
```
```shell
>  nix shell nixpkgs#libtiff.bin nixpkgs#python3 -c python3 /tmp/repro-tiffcmp.py
Executable: /nix/store/yh2gfp4a833bpyymb2b27f81aq1cq0ay-libtiff-4.7.2-bin/bin/tiffcmp
PASS: identical: expected exit 0, got 0
PASS: pixel differs: expected exit 1, got 1
    Scanline 0, pixel 0, sample 0: 00 ff
FAIL: DPI differs: expected exit 1, got 0
    XResolution: 72 144
FAIL: pixel AND DPI differ: expected exit 1, got 0
    XResolution: 72 144
```
