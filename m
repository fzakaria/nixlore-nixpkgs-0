From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CryptX versions before 0.088_001 for Perl have a stack buffer overflow in four AEAD decrypt_verify helpers
Date: Sun, 31 May 2026 12:53:35 +0000
Message-ID: <526350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526350
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41565](https://nvd.nist.gov/vuln/detail/CVE-2026-41565)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1800)

## Description

CryptX versions before 0.088_001 for Perl have a stack buffer overflow in four AEAD decrypt_verify helpers.

The gcm_decrypt_verify, ccm_decrypt_verify, chacha20poly1305_decrypt_verify and eax_decrypt_verify XS routines copied the caller-supplied authentication tag into a fixed 144-byte stack buffer (MAXBLOCKSIZE) without checking the supplied length. A longer tag overwrites the stack past the buffer. Version 0.088 added the clamp to gcm_decrypt_verify, and 0.088_001 added it to the other three.

Any caller of an affected helper that forwards an attacker-controlled tag longer than the buffer can trigger the overflow.

## References

- https://github.com/DCIT/perl-CryptX/commit/57e69e541b0718ca8724c2f61514322a2d859bc1.patch (`patch`)
- https://github.com/DCIT/perl-CryptX/commit/7e56347d420aaf43b2ee1586f4a230492ccf1642.patch (`patch`)
- https://metacpan.org/release/MIK/CryptX-0.088_001 (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/05/28/10

Affected packages
- `perlPackages.CryptX` (0.088@nixos-25.11, 0.088@nixos-unstable)
- `perl5Packages.CryptX` (0.088@nixos-unstable)
- `perl538Packages.CryptX` (0.088@nixos-25.11)
- `perl540Packages.CryptX` (0.088@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526350
