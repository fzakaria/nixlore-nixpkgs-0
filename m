From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper Validation of AES-GCM Authentication Tag Length in PKCS#7 Envelope Allows Authentication Bypass
Date: Sat, 11 Apr 2026 08:51:43 +0000
Message-ID: <508892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508892
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5500](https://nvd.nist.gov/vuln/detail/CVE-2026-5500)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1062)
- affected package maintainers: cc @fabaff, @vifino

## Description

wolfSSL's wc_PKCS7_DecodeAuthEnvelopedData() does not properly sanitize the AES-GCM authentication tag length received and has no lower bounds check. A man-in-the-middle can therefore truncate the mac field from 16 bytes to 1 byte, reducing the tag check from 2⁻¹²⁸ to 2⁻⁸.

## References

- https://github.com/wolfSSL/wolfssl/pull/10102

Affected packages
- `wolfssl` (5.9.0@nixos-25.11, 5.9.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508892
