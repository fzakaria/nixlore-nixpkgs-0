From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: traccar allows CSV formula injection via exported position data
Date: Wed, 06 May 2026 07:51:03 +0000
Message-ID: <517203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517203
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27644](https://nvd.nist.gov/vuln/detail/CVE-2026-27644)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1413)
- affected package maintainers: cc @frederictobiasc

## Description

Traccar is an open source GPS tracking system. In versions between 6.11.1 and 6.13.0, the CSV export functionality writes position data, including user-controlled device and computed attributes, to CSV output without proper escaping. An attacker can inject spreadsheet formulas through exported fields. When a manager or administrator opens the exported CSV file in spreadsheet software, this can cause formula execution and lead to command execution or data exfiltration. This has been patched in version 6.13.0.

## References

- [https://github.com/traccar/traccar/security/advisories/GHSA-745r-9qgj-x7m7](https://github.com/traccar/traccar/security/advisories/GHSA-745r-9qgj-x7m7) (`x_refsource_CONFIRM`, `exploit`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `traccar` (6.12.2@nixos-25.11, 6.12.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517203
