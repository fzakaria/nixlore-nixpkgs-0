From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Off-by-one access when processing crafted UDP responses
Date: Thu, 23 Apr 2026 09:34:35 +0000
Message-ID: <512716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512716
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33602](https://nvd.nist.gov/vuln/detail/CVE-2026-33602)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1245)
- affected package maintainers: cc @jojosch

## Description

A rogue backend can send a crafted UDP response with a query ID off by one related to the maximum configured value, triggering an out-of-bounds write leading to a denial of service.

## References

- https://www.dnsdist.org/security-advisories/powerdns-advisory-for-dnsdist-2026-04.html

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `dnsdist` (1.9.12@nixos-25.11, 2.0.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512716
