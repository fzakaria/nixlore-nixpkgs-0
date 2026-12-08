From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feedparser through 6.0.14 XSS via SVG xlink:href and Form Action
Date: Tue, 08 Dec 2026 14:14:49 +0000
Message-ID: <599326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599326
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3844)

## [CVE-2026-142694](https://tracker.security.nixos.org/suggestions/by-id/84276) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142694))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**feedparser through 6.0.14 XSS via SVG xlink:href and Form Action**
feedparser through 6.0.14 contains a cross-site scripting vulnerability in HTMLSanitizer.unknown_starttag() that allows javascript: URIs to bypass sanitization because scheme checks apply only to href attributes. Attackers controlling a consumed feed can embed javascript: URIs in SVG xlink:href or form action attributes to execute script in the rendering application's origin.

### References

- https://github.com/kurtmckee/feedparser/pull/620 (`patch`, `issue-tracking`)
- https://github.com/kurtmckee/feedparser/issues/619 (`exploit`, `issue-tracking`)
- https://gist.github.com/jacopotediosi/4026a2509d04559e17852169fd04c9eb (`exploit`)
- [VulnCheck Advisory: feedparser through 6.0.14 XSS via SVG xlink:href and Form Action](https://www.vulncheck.com/advisories/feedparser-through-6.0.14-xss-via-svg-xlink-href-and-form-action) (`third-party-advisory`)
- https://github.com/kurtmckee/feedparser/blob/14425f6851790184fbf7bbd8076de237d5f444f9/feedparser/urls.py#L146-L149 (`technical-description`)
- https://github.com/kurtmckee/feedparser/blob/14425f6851790184fbf7bbd8076de237d5f444f9/feedparser/sanitizer.py#L803-L807 (`technical-description`)

## Affected packages

- `python313Packages.feedparser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.feedparser+in%3Atitle))
  - 6.0.14@master
  - 6.0.12@release-26.05
  - 6.0.14@release-26.11
- `python314Packages.feedparser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.feedparser+in%3Atitle))
  - 6.0.14@master
  - 6.0.12@release-26.05
  - 6.0.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599326
