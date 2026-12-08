From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web: security issues <= 0.6.27
Date: Tue, 08 Dec 2026 14:03:03 +0000
Message-ID: <599280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599280
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3804)

## [CVE-2026-142261](https://tracker.security.nixos.org/suggestions/by-id/83310) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142261))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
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

**Calibre-Web through 0.6.27 Book Restriction Bypass via Send to eReader**
Calibre-Web through 0.6.27 contains an authorization bypass vulnerability that allows authenticated users to obtain restricted books because send_to_ereader loads books via calibre_db.get_book() without per-user visibility filters. Attackers with download permission and a configured eReader email can request hidden books by sequential numeric id to have the files emailed to an address they control.

### References

- https://github.com/janeczku/calibre-web/blob/0.6.27/cps/web.py#L1261-L1277 (`technical-description`)
- https://github.com/janeczku/calibre-web/commit/e3f6c501f3d7e41bc3042771b90ba5b1dcd09198 (`patch`)
- [VulnCheck Advisory: Calibre-Web through 0.6.27 Book Restriction Bypass via Send to eReader](https://www.vulncheck.com/advisories/calibre-web-through-0.6.27-book-restriction-bypass-via-send-to-ereader) (`third-party-advisory`)

## [CVE-2026-142260](https://tracker.security.nixos.org/suggestions/by-id/83608) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142260))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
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

**Calibre-Web through 0.6.27 Book Restriction Bypass via /ajax/book/<uuid>**
Calibre-Web through 0.6.27 contains an authorization bypass vulnerability in the /ajax/book/<uuid> metadata endpoint that allows logged-in users or anonymous visitors to view hidden books by skipping common_filters() restrictions. Attackers can supply unescaped SQL LIKE patterns such as % or partial uuids to enumerate restricted books and retrieve their titles, authors, descriptions, and formats.

### References

- https://github.com/janeczku/calibre-web/blob/0.6.27/cps/opds.py#L447-L458 (`technical-description`)
- https://github.com/janeczku/calibre-web/commit/e3f6c501f3d7e41bc3042771b90ba5b1dcd09198 (`patch`)
- [VulnCheck Advisory: Calibre-Web through 0.6.27 Book Restriction Bypass via /ajax/book/<uuid>](https://www.vulncheck.com/advisories/calibre-web-through-0.6.27-book-restriction-bypass-via-ajax-book-uuid) (`third-party-advisory`)

## [CVE-2026-142262](https://tracker.security.nixos.org/suggestions/by-id/83874) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142262))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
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

**Calibre-Web through 0.6.27 Book Restriction Bypass via Shelf Add Endpoint**
Calibre-Web through 0.6.27 contains an authorization bypass vulnerability in add_to_shelf that allows authenticated users with edit shelves permission to add restricted books to their shelves. Attackers can enumerate hidden book ids via differing endpoint responses and read hidden titles from the image title attribute on the shelf ordering page.

### References

- https://github.com/janeczku/calibre-web/blob/0.6.27/cps/shelf.py#L74-L80 (`technical-description`)
- https://github.com/janeczku/calibre-web/commit/e3f6c501f3d7e41bc3042771b90ba5b1dcd09198 (`patch`)
- https://github.com/janeczku/calibre-web/blob/0.6.27/cps/templates/shelf_order.html#L12-L16 (`technical-description`)
- [VulnCheck Advisory: Calibre-Web through 0.6.27 Book Restriction Bypass via Shelf Add Endpoint](https://www.vulncheck.com/advisories/calibre-web-through-0.6.27-book-restriction-bypass-via-shelf-add-endpoint) (`third-party-advisory`)

## Affected packages

- `calibre-web` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calibre-web+in%3Atitle))
  - 0.6.26-unstable-2026-03-01@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599280
