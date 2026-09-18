From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Imager: security issues < 1.0035 (needs a backport)
Date: Fri, 18 Sep 2026 09:32:19 +0000
Message-ID: <564502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564502
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2634)

## [CVE-2026-73639](https://nvd.nist.gov/vuln/detail/CVE-2026-73639)

**Imager::File::PNG versions from 1.003 before 1.004 for Perl write past the end of the row buffer reading a PNG with a tRNS transparency chunk in read_direct8**
Imager::File::PNG versions from 1.003 before 1.004 for Perl write past the end of the row buffer reading a PNG with a tRNS transparency chunk in read_direct8.

With a tRNS chunk, read_direct8() adds an alpha channel to the image it creates but still sizes the row buffer from the original channel count. libpng expands the transparency into that extra channel, so png_read_row() fills one channel more than the buffer holds, at one byte per sample, and writes width bytes past the end of the allocation. Palette images go to read_paletted() and 16-bit images to read_direct16(), which sizes its buffer from png_get_rowbytes() and allocates enough for the expanded row.

The same reader ships bundled in the Imager distribution.

Reading an attacker-supplied PNG through Imager->read() corrupts the heap, which can crash the process.

### References

- https://github.com/tonycoz/imager/security/advisories/GHSA-jhx5-34j8-9g88 (`vendor-advisory`)
- https://github.com/tonycoz/imager/commit/d973bd7e8843f084e8071caa24b89545c88b1e4b.patch (`patch`)
- https://github.com/tonycoz/imager/pull/567 (`issue-tracking`)
- https://metacpan.org/release/TONYC/Imager-File-PNG-1.004/changes (`release-notes`)
- https://metacpan.org/release/TONYC/Imager-1.035/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/09/17/6

### Affected packages

- `perlPackages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable
- `perl5Packages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable

## [CVE-2026-73638](https://nvd.nist.gov/vuln/detail/CVE-2026-73638)

**Imager versions from 0.45_02 before 1.035 for Perl read outside the EXIF block via unchecked start offsets in tiff_load_ifd**
Imager versions from 0.45_02 before 1.035 for Perl read outside the EXIF block via unchecked start offsets in tiff_load_ifd.

tiff_load_ifd() validates an IFD entry's data by checking that `entry->offset + entry->size` stays within the EXIF block, and never checks the start offset itself. Where that sum is not the real end of the data, the check passes with the entry starting outside the block.

Through 1.032 `entry->offset` is a plain int, so on the usual two's-complement implementations an offset with the high bit set converts to negative and the sum can land back inside the block. From 1.033 the field is a size_t and the addition wraps only where size_t is 32 bits. The IFD's own start offset is checked the same way and wraps where unsigned long is 32 bits, which includes 64-bit Windows.

Any caller of Imager->read() on an attacker-supplied image may receive EXIF tags holding bytes from outside the block, or crash the process.

### References

- https://github.com/tonycoz/imager/security/advisories/GHSA-j47j-8w8p-3mmc (`vendor-advisory`)
- https://github.com/tonycoz/imager/commit/48ba8ac0749f89466b6e6681fb88cbdb51086ebd.patch (`patch`)
- https://github.com/tonycoz/imager/commit/6f1fd003a8e48c7e6e58b7019a04cc71bbfec2c3.patch (`patch`)
- https://github.com/tonycoz/imager/issues/568 (`issue-tracking`)
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1144226 (`issue-tracking`)
- https://metacpan.org/release/TONYC/Imager-1.035/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/09/17/5

### Affected packages

- `perlPackages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable
- `perl5Packages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable

### Additional comment
```
Needs a backport to stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564502
