From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet has a JWT signature bypass vulnerability in Azure AD MDM enrollment
Date: Fri, 23 Jan 2026 09:31:12 +0000
Message-ID: <482985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482985
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23518](https://nvd.nist.gov/vuln/detail/CVE-2026-23518)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0084)
- affected package maintainers: cc @LeSuisse

## Description

Fleet is open source device management software. In versions prior to 4.78.3, 4.77.1, 4.76.2, 4.75.2, and 4.53.3, a vulnerability in Fleet's Windows MDM enrollment flow could allow an attacker to submit forged authentication tokens that are not properly validated. Because JWT signatures were not verified, Fleet could accept attacker-controlled identity claims, enabling enrollment of unauthorized devices under arbitrary Azure AD user identities. Versions 4.78.3, 4.77.1, 4.76.2, 4.75.2, and 4.53.3 fix the issue. If an immediate upgrade is not possible, affected Fleet users should temporarily disable Windows MDM.

Affected packages
- `fleet` (4.67.3@nixos-25.05, 4.75.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-63m5-974w-448v
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482985
