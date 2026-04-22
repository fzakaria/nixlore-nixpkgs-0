From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential buffer under-read in ungetwc
Date: Wed, 22 Apr 2026 14:51:01 +0000
Message-ID: <512406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512406
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5928](https://nvd.nist.gov/vuln/detail/CVE-2026-5928)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1203)
- affected package maintainers: cc @balsoft, @pyrox0, @infinisil, @Ma27, @ConnorBaker

## Description

Calling the ungetwc function on a FILE stream with wide characters encoded in a character set that has overlaps between its single byte and multi-byte character encodings, in the GNU C Library version 2.43 or earlier, may result in an attempt to read bytes before an allocated buffer, potentially resulting in unintentional disclosure of neighboring data in the heap, or a program crash.

A bug in the wide character pushback implementation (_IO_wdefault_pbackfail in libio/wgenops.c) causes ungetwc() to operate on the regular character buffer (fp->_IO_read_ptr) instead of the actual wide-stream read pointer (fp->_wide_data->_IO_read_ptr). The program crash may happen in cases where fp->_IO_read_ptr is not initialized and hence points to NULL. The buffer under-read requires a special situation where the input character encoding is such that there are overlaps between single byte representations and multibyte representations in that encoding, resulting in spurious matches. The spurious match case is not possible in the standard Unicode character sets.

## References

- https://sourceware.org/bugzilla/show_bug.cgi?id=33998

Affected packages
- `glibc` (2.40-218@nixos-25.11, 2.42-51@nixos-unstable)

## Additional comment
```
https://www.openwall.com/lists/oss-security/2026/04/20/9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512406
