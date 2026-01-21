From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wordexp with WRDE_REUSE and WRDE_APPEND may return uninitialized memory
Date: Wed, 21 Jan 2026 19:35:31 +0000
Message-ID: <482394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482394
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-15281](https://nvd.nist.gov/vuln/detail/CVE-2025-15281)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0072)
- affected package maintainers: cc @ConnorBaker, @Ma27

## Description

Calling wordexp with WRDE_REUSE in conjunction with WRDE_APPEND in the GNU C Library version 2.0 to version 2.42 may cause the interface to return uninitialized memory in the we_wordv member, which on subsequent calls to wordfree may abort the process.

Affected packages
- `glibc` (2.40-66@nixos-25.05, 2.40-66@nixos-unstable)

## Additional comment
```
Upstream advisory: https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2026-0003;h=b7a6e83a1096b20e50613581f6de148302752ff3;hb=HEAD
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482394
