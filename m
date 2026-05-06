From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: traccar allows XML injection in KML and GPX exports
Date: Wed, 06 May 2026 07:50:31 +0000
Message-ID: <517194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517194
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27693](https://nvd.nist.gov/vuln/detail/CVE-2026-27693)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1405)
- affected package maintainers: cc @frederictobiasc

## Description

Traccar is an open source GPS tracking system. In org.traccar:traccar versions starting at 6.11.1 before 6.13.0, the KML and GPX export functionality writes device names to XML output without proper escaping. An attacker with low privileges can create a device with a crafted name that injects XML content into exported files. If another user exports and opens the affected KML or GPX file, this can corrupt the file structure and spoof exported location data. This issue is fixed in version 6.13.0.

## References

- [https://github.com/traccar/traccar/security/advisories/GHSA-32pj-vrqc-x656](https://github.com/traccar/traccar/security/advisories/GHSA-32pj-vrqc-x656) (`x_refsource_CONFIRM`)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:N/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `traccar` (6.12.2@nixos-25.11, 6.12.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517194
