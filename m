From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?xrdp:_RDP_MAC_signature_(dataSignature)_never_verified_on_recei?= =?utf-8?q?ve_=E2=80=94_integrity_bypass_in_non-TLS_mode?=
Date: Sun, 19 Apr 2026 15:25:07 +0000
Message-ID: <511436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511436
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32105](https://nvd.nist.gov/vuln/detail/CVE-2026-32105)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1167)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. In versions through 0.10.5, xrdp does not implement verification for the Message Authentication Code (MAC) signature of encrypted RDP packets when using the "Classic RDP Security" layer. While the sender correctly generates signatures, the receiving logic lacks the necessary implementation to validate the 8-byte integrity signature, causing it to be silently ignored. An unauthenticated attacker with man-in-the-middle (MITM) capabilities can exploit this missing check to modify encrypted traffic in transit without detection. It does not affect connections where the TLS security layer is enforced. This issue has been fixed in version 0.10.6. If users are unable to immediately upgrade, they should configure xrdp.ini to enforce TLS security (security_layer=tls) to ensure end-to-end integrity.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-j2jm-c596-c5q3](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-j2jm-c596-c5q3) (`x_refsource_CONFIRM`)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511436
