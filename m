From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Archive::Tar versions before 3.10 for Perl allow memory exhaustion via attacker controlled entry size field in tar header
Date: Wed, 27 May 2026 10:05:06 +0000
Message-ID: <524777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524777
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-9538](https://nvd.nist.gov/vuln/detail/CVE-2026-9538)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1724)

## Description

Archive::Tar versions before 3.10 for Perl allow memory exhaustion via attacker controlled entry size field in tar header.

_read_tar() reads each entry's payload with $handle->read($$data, $block), where $block is derived from the entry's 12-byte size field in the tar header with no upper bound on that value.

A crafted header declaring a multi-gigabyte size causes Perl to allocate a scalar of that size.

## References

- https://github.com/jib/archive-tar-new/commit/f9af01426038e29d9578825a0cd3626946ab08c7.patch (`patch`)
- https://metacpan.org/release/BINGOS/Archive-Tar-3.10/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/05/26/4

Affected packages
- `perlPackages.ArchiveTar` (3.02@nixos-25.11, 3.02@nixos-unstable)
- `perl5Packages.ArchiveTar` (3.02@nixos-unstable)
- `perl538Packages.ArchiveTar` (3.02@nixos-25.11)
- `perl540Packages.ArchiveTar` (3.02@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524777
