From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Integer overflow in memalign leads to heap corruption
Date: Fri, 16 Jan 2026 20:30:51 +0000
Message-ID: <480802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480802
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0861](https://nvd.nist.gov/vuln/detail/CVE-2026-0861)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0013)
- affected package maintainers: cc @ConnorBaker, @Ma27

## Description

Passing too large an alignment to the memalign suite of functions (memalign, posix_memalign, aligned_alloc, valloc, pvalloc) in the GNU C Library version 2.30 to 2.42 may result in an integer overflow, which could consequently result in a heap corruption.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack vector (AV): LOCAL
- Attack complexity (AC): LOW
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): HIGH
- Integrity impact (I): HIGH
- Availability impact (A): HIGH

Affected packages
- `libc` (2.40-66@nixos-unstable)
- `glibc` (2.40-66@nixos-25.05, 2.40-66@nixos-unstable)
- `glibc_multi` (2.40-66@nixos-25.05, 2.40-66@nixos-unstable)
- `glibc_memusage` (2.40-66@nixos-25.05, 2.40-66@nixos-unstable)

## Additional comment
```
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0001
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480802
