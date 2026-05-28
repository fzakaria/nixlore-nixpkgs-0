From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IO::Compress versions from 2.207 before 2.220 for Perl ship a zipdetails CLI tool that crashes with undefined subroutine on Info-ZIP Unix Extra Field with 8-byte UID or GID
Date: Thu, 28 May 2026 18:10:34 +0000
Message-ID: <525298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-48961](https://nvd.nist.gov/vuln/detail/CVE-2026-48961)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1762)

## Description

IO::Compress versions from 2.207 before 2.220 for Perl ship a zipdetails CLI tool that crashes with undefined subroutine on Info-ZIP Unix Extra Field with 8-byte UID or GID.

When decode_ux() in bin/zipdetails handles an Info-ZIP Unix Extra Field (tag 0x7875) with UID Size or GID Size set to 8, causing zipdetails to decode an 8-byte UID or GID value, it dispatches through decodeLitteEndian(), which calls a misnamed helper unpackValueQ. The actual function defined in the same file is unpackValue_Q (with underscore); the call raises 'Undefined subroutine &main::unpackValueQ' and the script exits with status 255.

Library callers of IO::Compress and IO::Uncompress are not affected; the defect is in the bundled CLI tool.

## References

- https://github.com/pmqs/IO-Compress/commit/33c89d03d6e746ed2ead4f2f6570d47864c61bc7.patch (`patch`)
- https://metacpan.org/release/PMQS/IO-Compress-2.220/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/05/27/3

Affected packages
- `perlPackages.IOCompress` (2.206@nixos-25.11, 2.206@nixos-unstable)
- `perl5Packages.IOCompress` (2.206@nixos-unstable)
- `perl538Packages.IOCompress` (2.206@nixos-25.11)
- `perl540Packages.IOCompress` (2.206@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525298
