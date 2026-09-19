From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openimageio: security issues < 3.1.16.0
Date: Sat, 19 Sep 2026 10:12:46 +0000
Message-ID: <564867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564867
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2667)

## [CVE-2026-59156](https://nvd.nist.gov/vuln/detail/CVE-2026-59156)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: Unbounded recursion in FITS header parser leads to stack overflow**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1, A crafted fits stream containing consecutive 2880-byte header blocks without the mandatory end keyword makes fitsinput::read_fits_header() call itself without a depth bound. repeated recursive parsing exhausts the application stack, resulting in denial of service. The affected implementation is identified by src/fits.imageio/fitsinput.cpp, FitsInput::read_fits_header(), END keyword, and 2880-byte FITS header blocks, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xvwr-x6ch-v2fq](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xvwr-x6ch-v2fq) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5248](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5248) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/b0de7d40d06eb4abc7ef14c1321a1a2a976d8c1c](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/b0de7d40d06eb4abc7ef14c1321a1a2a976d8c1c) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-65969](https://nvd.nist.gov/vuln/detail/CVE-2026-65969)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: TGA-to-GIF palette split signed overflow causes SIGSEGV**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, A truncated tga can leave a pending gif frame that is processed during output close. gifsplitpalette() computes numpixels multiplied by the palette partition width in signed 32-bit arithmetic; a large image overflows that intermediate, corrupts subpixelsa, and drives an out-of-bounds read while building the gif palette, resulting in a process crash and denial of service. The affected implementation is identified by src/gif.imageio/gif.h, GifSplitPalette(), numPixels, subPixelsA, GIFOutput, and truncated TGA input, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-9mwc-fjgj-8wmq](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-9mwc-fjgj-8wmq) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5292](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5292) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/134977da625a84fc5a09a34321806f1fe0093c24](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/134977da625a84fc5a09a34321806f1fe0093c24) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-59181](https://nvd.nist.gov/vuln/detail/CVE-2026-59181)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**OpenImageIO: Stack buffer overflow in OpenImageIO Cineon reader via unchecked numberOfElements**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1, A crafted cineon file can supply a numberofelements value greater than the format maximum of eight. cineoninput::open() uses that unchecked value as the loop bound while filling the fixed strings[8] array, writing pointers beyond the stack buffer and into adjacent state, resulting in memory corruption and denial of service. The affected implementation is identified by src/cineon.imageio/cineoninput.cpp, CineonInput::open(), numberOfElements, and strings[8], which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xh8r-vmqq-56pp](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xh8r-vmqq-56pp) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5250](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5250) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/908f22f5528e88e5e96184c194caa26b54b2b85f](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/908f22f5528e88e5e96184c194caa26b54b2b85f) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-59956](https://nvd.nist.gov/vuln/detail/CVE-2026-59956)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: Heap-buffer-overread in IffInput::readimg() when ZBUFFER flag is set**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1, An uncompressed 16-bit iff image with a z-buffer makes iffinput::readimg() allocate a temporary scanline from m_header.rgba_count but copy from it using m_header.pixel_bytes(), whose stride also includes z-buffer bytes. the oversized memcpy reads beyond the temporary heap buffer and copies adjacent memory into the output image, resulting in a crash or disclosure of adjacent heap data. The affected implementation is identified by src/iff.imageio/iffinput.cpp, IffInput::readimg(), m_header.rgba_count, and m_header.pixel_bytes(), which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.20.0, 3.1.15.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-hjfv-gvxc-qgvh](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-hjfv-gvxc-qgvh) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5251](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5251) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/f01bd16764b2a06f372899e3e302280a7f9c8c02](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/f01bd16764b2a06f372899e3e302280a7f9c8c02) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.20.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.15.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-63420](https://nvd.nist.gov/vuln/detail/CVE-2026-63420)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: PSD RawColor indexed image out-of-bounds read in `interleave_row`**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, An indexed psd with transparency metadata creates fewer stored channel_buffers than the spec.nchannels value advertised by the rawcolor path. when oiio:rawcolor or psd:rawdata is enabled, psdinput::read_native_scanline() passes spec.nchannels to psdinput::interleave_row(), which indexes beyond channel_buffers, resulting in a heap out-of-bounds read and process crash. The affected implementation is identified by src/psd.imageio/psdinput.cpp, PSDInput::read_native_scanline(), PSDInput::interleave_row(), oiio:RawColor, psd:RawData, channel_buffers, and spec.nchannels, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-x877-h4xx-5m5j](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-x877-h4xx-5m5j) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5307](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5307) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/4995b25b8216552630e0aee0d8870e0d3aaae7ee](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/4995b25b8216552630e0aee0d8870e0d3aaae7ee) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-63638](https://nvd.nist.gov/vuln/detail/CVE-2026-63638)

**8.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**OpenImageIO: Cineon invalid bit depth heap out-of-bounds write**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, A crafted cineon image can declare unsupported component bit depth 26. cineoninput::open() maps it to a 32-bit imagespec, but libcineon maps the unsupported depth to an 8-byte value, so cineoninput::read_native_scanline() causes attacker-controlled data to be written beyond the 4-byte-per-pixel caller buffer, resulting in a heap out-of-bounds write and memory corruption. The affected implementation is identified by src/cineon.imageio/cineoninput.cpp, CineonInput::open(), CineonInput::read_native_scanline(), ComponentDataSize(), bit depth 26, and ImageSpec, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-9hxv-jvgr-3x8g](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-9hxv-jvgr-3x8g) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5283](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5283) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/6f2b2e85b3b3933ccc5a46303d5535f99bfa39fb](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/6f2b2e85b3b3933ccc5a46303d5535f99bfa39fb) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-63419](https://nvd.nist.gov/vuln/detail/CVE-2026-63419)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**OpenImageIO: IFF ZBUFFER tile read writes past caller tile buffer**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, A zbuffer-only tiled iff is exposed with a 16-bit public imagespec while the decoder retains a 32-bit internal pixel size. iffinput::read_native_tile() copies according to m_header.pixel_bytes() rather than imagespec::tile_bytes(true), and a failed read can leave m_buf nonempty so a later call copies partially initialized data into the undersized caller buffer, resulting in a heap out-of-bounds write and memory corruption. The affected implementation is identified by src/iff.imageio/iffinput.cpp, IffInput::read_native_tile(), ImageSpec::tile_bytes(true), m_header.pixel_bytes(), ZBUFFER, and m_buf, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-w6wc-gcf4-5pj2](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-w6wc-gcf4-5pj2) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5268](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5268) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/9cda48b150294c7f024e680a6c9b0402e50f4816](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/9cda48b150294c7f024e680a6c9b0402e50f4816) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

### Additional comment
```
Needs something for stable
```
## [CVE-2026-67549](https://nvd.nist.gov/vuln/detail/CVE-2026-67549)

**7.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**OpenImageIO: TIFF 1-bit CMYK bit conversion heap out-of-bounds write**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.1.16.0, A crafted 1-bit contiguous cmyk tiff is exposed through a native uint1 imagespec, so callers allocate a bit-packed buffer. tiffinput::read_native_scanline_locked() nevertheless invokes tiffinput::bit_convert() with 8-bit output and writes one expanded byte per value into that smaller buffer, resulting in a heap out-of-bounds write and memory corruption. The affected implementation is identified by src/tiff.imageio/tiffinput.cpp, TIFFInput::bit_convert(), TIFFInput::read_native_scanline_locked(), PHOTOMETRIC_SEPARATED, 1-bit CMYK, and native uint1 ImageSpec, which define the relevant source path, functions, state, and trigger. This issue is fixed in 3.1.16.0.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-3wxw-rqhw-j2w4](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-3wxw-rqhw-j2w4) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5296](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5296) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/6e9b86ee4cce8fd7bed6cfb101a266d8f8a296d4](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/6e9b86ee4cce8fd7bed6cfb101a266d8f8a296d4) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-65970](https://nvd.nist.gov/vuln/detail/CVE-2026-65970)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: TIFF multithreaded scanline read use-after-scope in `TIFFInput::read_native_scanlines`**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.1.16.0, a crafted ZIP-compressed TIFF processed with TIFF multithreading enabled can make TIFFInput::read_native_scanlines() return through an error path while asynchronous strip-decompression work remains queued. Because task_set is declared before ok and compressed_scratch, those captured objects are destroyed before the task-set destructor waits, allowing worker tasks to use stale stack and heap storage, resulting in a use-after-scope crash and denial of service. The affected implementation is identified by src/tiff.imageio/tiffinput.cpp, TIFFInput::read_native_scanlines(), task_set, ok, compressed_scratch, and uncompress_one_strip(), which define the relevant source path, functions, state, and trigger. This issue is fixed in 3.1.16.0.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-v278-gpwr-r836](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-v278-gpwr-r836) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5294](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5294) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/31201c22df477b105b105c0dcfbf5d3d46db431b](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/31201c22df477b105b105c0dcfbf5d3d46db431b) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

### Additional comment
```
Backport needed
```
## [CVE-2026-63635](https://nvd.nist.gov/vuln/detail/CVE-2026-63635)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: PSD RawColor invalid color mode causes global out-of-bounds read and allocation DoS**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, A crafted psd with an invalid color_mode bypasses normal validation when oiio:rawcolor or psd:rawdata is enabled. psdinput::setup() then uses the attacker-controlled value to index fixed color-mode tables, causing a global out-of-bounds read and potentially a bogus allocation, resulting in denial of service. The affected implementation is identified by src/psd.imageio/psdinput.cpp, PSDInput::validate_header(), PSDInput::setup(), oiio:RawColor, psd:RawData, color_mode, and mode_channel_count, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-3c8w-9xvm-r6gf](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-3c8w-9xvm-r6gf) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5282](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5282) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/50481b0f90932a4675f65f3cc26407139cb9e20e](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/50481b0f90932a4675f65f3cc26407139cb9e20e) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

## [CVE-2026-63422](https://nvd.nist.gov/vuln/detail/CVE-2026-63422)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**OpenImageIO OpenEXR plugin partial edge tile heap out-of-bounds write**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1, A valid tiled openexr image whose width is not a multiple of its tile width can trigger an overflow when a caller reads a partial edge-tile rectangle. openexrinput::read_native_tiles() copies each row into the caller buffer using the padded whole-tile scanline_stride rather than user_scanline_bytes for the requested rectangle, resulting in a heap out-of-bounds write and memory corruption. The affected implementation is identified by src/openexr.imageio/exrinput.cpp, OpenEXRInput::read_native_tiles(), partial edge tile, user_scanline_bytes, and scanline_stride, which define the relevant source path, functions, state, and trigger. This issue is fixed in versions 3.0.21.0, 3.1.16.0, and 3.2.0.3-beta1.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xh5r-whph-qmc5](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-xh5r-whph-qmc5) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5295](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5295) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/7303134f13b0f9dc738b8ecabecd8c9f90cbd4c9](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/7303134f13b0f9dc738b8ecabecd8c9f90cbd4c9) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.21.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.16.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @yzx9

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564867
