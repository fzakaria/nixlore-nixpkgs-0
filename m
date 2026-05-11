From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net::CIDR::Lite versions before 0.24 for Perl does not properly consider extraneous zero characters in CIDR mask values, which may allow IP ACL bypass
Date: Mon, 11 May 2026 17:53:48 +0000
Message-ID: <519094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519094
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45191](https://nvd.nist.gov/vuln/detail/CVE-2026-45191)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1474)

## Description

Net::CIDR::Lite versions before 0.24 for Perl does not properly consider extraneous zero characters in CIDR mask values, which may allow IP ACL bypass.

Mask forms like "/00" and "/01" pass validation and parse to the same prefix as their unpadded value.

See also CVE-2026-45190.

## References

- https://github.com/stigtsp/Net-CIDR-Lite/commit/24e2c439ec405e5256024b9acefd4f7008c5ed0c.patch (`patch`)
- https://metacpan.org/release/STIGTSP/Net-CIDR-Lite-0.24/changes (`release-notes`)
- https://www.cve.org/CVERecord?id=CVE-2026-45190 (`related`)

Affected packages
- `perlPackages.NetCIDRLite` (0.23@nixos-25.11, 0.23@nixos-unstable)
- `perl5Packages.NetCIDRLite` (0.23@nixos-unstable)
- `perl538Packages.NetCIDRLite` (0.23@nixos-25.11)
- `perl540Packages.NetCIDRLite` (0.23@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519094
