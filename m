From: "valentinsoe" <valentinsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libppd links Sortix libz instead of zlib; in cups-filters it hijacks libz.so.1 for qpdf, some PDFs print blank
Date: Tue, 24 Nov 2026 14:45:33 +0000
Message-ID: <592605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592605
X-GitHub-Login: valentinsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs/by-name/li/libppd/package.nix` takes `libz` (Sortix's zlib 1.2.8 fork) as an input, while qpdf, poppler, etc. link `zlib`. Both provide the soname `libz.so.1`. In the CUPS filter process (`cups-filters`' `universal`, which loads libppd and libqpdf), the Sortix copy is loaded first and **qpdf's `inflate` binds to it**:
```
binding file .../qpdf-12.3.2-lib/lib/libqpdf.so.30 to .../libz-1.2.8.2025.03.07/lib/libz.so.1: normal symbol `inflate'
```
The Sortix fork is stricter than zlib about the window size declared in the zlib header (RFC 1950 CINFO). PDFs whose Flate streams declare a smaller window than they use (seen in the wild: invoices from a Portuguese invoicing package) are accepted by zlib and by every viewer, but in pdftopdf:
```
WARNING: temp file (offset 366): error decoding stream data for object 5 0: stream inflate: inflate: data: invalid distance too far back
```
and the page prints **blank**, while the job reports success. `qpdf --check` on the same file (standalone, real zlib) reports no errors.

### Steps to reproduce

1. `python3 mkrepro.py repro.pdf` (script below; builds a 1-page PDF whose content stream is valid zlib data with the header changed to an 8 KB window while back-references reach ~16 KB; `zlib.decompress` accepts it).
2. Print it through CUPS on NixOS (any PPD/raster queue; seen with HPLIP hpcups), or run `cups-filters`' `lib/cups/filter/universal` directly with `CONTENT_TYPE=application/pdf FINAL_CONTENT_TYPE=application/vnd.cups-raster`.
3. Output raster is blank; log shows the inflate error above.

### Expected behavior

Same as other distros (which build libppd on zlib): the page renders.

### Verified fix
```nix
libppd = prev.libppd.override { libz = final.zlib; };
```
With that, `LD_DEBUG=bindings` shows libqpdf binding `inflate` to `zlib-1.3.2`, no warning, and both the repro and the real-world PDF render (raster ink 0 % → ~3 %). libppd upstream only requires a zlib (OpenPrinting/libppd#48).

### Additional context

- About 30 packages in nixpkgs take `libz` rather than `zlib` as an input (e.g. bootc, martin, saunafs, spatialite-tools, inko, some python modules). Wherever one shares a process with zlib users, the same silent soname clash decides which implementation everybody gets. Worth checking whether those were meant to be `zlib`.
- nixpkgs revision: nixos-26.05 (20261116.f684076); libppd 2.1.1, libcupsfilters 2.1.1, cups-filters 2.0.1, qpdf 12.3.2, zlib 1.3.2, libz 1.2.8.2025.03.07.

### Notify maintainers

(libppd has no maintainers listed; libz has none either. Printing team / whoever touched libppd last.)

mkrepro.py
```python
"""Synthetic repro: one-page PDF whose content stream is valid zlib data except
the header declares an 8 KB window (CINFO=5) while back-references reach ~16 KB.
Standard zlib inflates it; strict inflaters reject it."""
import os, sys, zlib

rnd = os.urandom(8000).hex().encode()          # 16000 bytes, incompressible-ish
content = (b"BT /F1 36 Tf 72 700 Td (zlib window repro) Tj ET\n"
           b"8 w 72 300 450 300 re S\n"
           b"% " + rnd + b"\n% " + rnd + b"\n")  # 2nd copy matches 16 KB back
comp = bytearray(zlib.compress(content, 9))
assert comp[0] == 0x78
cmf = 0x58                                       # CINFO=5 -> 8 KB window
flg = comp[1] & 0xE0
flg |= (31 - ((cmf * 256 + flg) % 31)) % 31
comp[0], comp[1] = cmf, flg
assert (comp[0] * 256 + comp[1]) % 31 == 0
assert zlib.decompress(bytes(comp)) == content   # standard zlib accepts it

objs = [
    b"<< /Type /Catalog /Pages 2 0 R >>",
    b"<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
    b"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] "
    b"/Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>",
    b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
    b"<< /Filter /FlateDecode /Length %d >>\nstream\n" % len(comp) + bytes(comp) + b"\nendstream",
]
out = bytearray(b"%PDF-1.4\n")
offs = []
for i, o in enumerate(objs, 1):
    offs.append(len(out))
    out += b"%d 0 obj\n" % i + o + b"\nendobj\n"
x = len(out)
out += b"xref\n0 %d\n0000000000 65535 f \n" % (len(objs) + 1)
out += b"".join(b"%010d 00000 n \n" % o for o in offs)
out += b"trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%d\n%%%%EOF\n" % (len(objs) + 1, x)
open(sys.argv[1], "wb").write(out)
print("wrote", sys.argv[1], len(out), "bytes")
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592605
