From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IO::Uncompress::Unzip versions before 2.220 for Perl allow CPU exhaustion via per-byte read loop in fastForward
Date: Thu, 28 May 2026 18:10:42 +0000
Message-ID: <525302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525302
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-48959](https://nvd.nist.gov/vuln/detail/CVE-2026-48959)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1766)

## Description

IO::Uncompress::Unzip versions before 2.220 for Perl allow CPU exhaustion via per-byte read loop in fastForward.

fastForward() compares length $offset (the digit count of the offset, 1 to 19) against the chunk size $c instead of $offset itself, so $c shrinks from 16 KiB to 1-19 bytes per iteration.

Extracting a named entry from an attacker supplied zip via IO::Uncompress::Unzip->new($zip, Name => $target) drives a per-byte read loop scaling with the entry's compressed size, up to the non-Zip64 4 GiB cap.

## References

- https://github.com/pmqs/IO-Compress/commit/68db44076f4c1a86a2ffe53a958eac6cabaf72e2.patch (`patch`)
- https://metacpan.org/release/PMQS/IO-Compress-2.220/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/05/27/2

Affected packages
- `perlPackages.IOCompress` (2.206@nixos-25.11, 2.206@nixos-unstable)
- `perl5Packages.IOCompress` (2.206@nixos-unstable)
- `perl538Packages.IOCompress` (2.206@nixos-25.11)
- `perl540Packages.IOCompress` (2.206@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525302
