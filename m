From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: traccar allows stored HTML injection in notification emails
Date: Wed, 06 May 2026 07:50:25 +0000
Message-ID: <517192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517192
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27694](https://nvd.nist.gov/vuln/detail/CVE-2026-27694)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1403)
- affected package maintainers: cc @frederictobiasc

## Description

Traccar is an open source GPS tracking system. In org.traccar:traccar versions starting at 6.11.1 before 6.13.0, the email notification templates insert user-controlled device, geofence, and driver names into HTML email output without proper escaping. An attacker with low privileges can store crafted HTML in these fields, which is then rendered in notification emails sent to other users with access to the affected devices. This can lead to phishing or spoofed email content. This issue is fixed in version 6.13.0.

## References

- [https://github.com/traccar/traccar/security/advisories/GHSA-6hfr-mj4m-hrvv](https://github.com/traccar/traccar/security/advisories/GHSA-6hfr-mj4m-hrvv) (`x_refsource_CONFIRM`, `exploit`)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `traccar` (6.12.2@nixos-25.11, 6.12.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517192
