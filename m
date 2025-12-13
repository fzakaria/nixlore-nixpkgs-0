From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper Validation of Signature Algorithm Used in TLS 1.3 CertificateVerify
Date: Sat, 13 Dec 2025 16:04:50 +0000
Message-ID: <470470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470470
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-11934](https://nvd.nist.gov/vuln/detail/CVE-2025-11934)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0011)
- affected package maintainers: cc `@vifino`, `@fabaff`

## Description

Improper input validation in the TLS 1.3 CertificateVerify signature algorithm negotiation in wolfSSL 5.8.2 and earlier on multiple platforms allows for downgrading the signature algorithm used. For example when a client sends ECDSA P521 as the supported signature algorithm the server previously could respond as ECDSA P256 being the accepted signature algorithm and the connection would continue with using ECDSA P256, if the client supports ECDSA P256.

Affected packages
- `wolfssl` (5.8.2@nixos-25.05, 5.8.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470470
