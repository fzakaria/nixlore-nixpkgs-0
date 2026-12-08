From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolibarr 22.0.0 before 24.0.4 Broken Object-Level Authorization in EventAttendees API
Date: Tue, 08 Dec 2026 16:00:26 +0000
Message-ID: <599428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599428
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3902)

## [CVE-2026-144944](https://tracker.security.nixos.org/suggestions/by-id/85674) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144944))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Dolibarr 22.0.0 before 24.0.4 Broken Object-Level Authorization in EventAttendees API**
Dolibarr ERP CRM versions 22.0.0 through 24.0.3 contain a broken object-level authorization vulnerability in the EventAttendees REST API that allows authenticated users with generic project permissions, but without access to all projects, to bypass project-level access checks. The create, update, and delete methods call the access check with a project ID of 0, which the check treats as authorized, instead of validating the attendee's actual project. Attackers with a valid low-privilege API token can create, modify, and delete event attendees in private projects they cannot read, and can move attendees into a project they can access to expose private notes, resulting in unauthorized data disclosure, persistent unauthorized modification, and deletion of other users' project data.

### References

- [Vendor Patch](https://github.com/Dolibarr/dolibarr/releases/tag/24.0.4) (`release-notes`, `patch`)
- https://github.com/Dolibarr/dolibarr/commit/939f8da7bdc362a7651fe1d25b898f03868ee8a2 (`issue-tracking`)
- https://github.com/Dolibarr/dolibarr/commit/b311ea4de49a3614e6222e6637f2e6f501951737 (`issue-tracking`)
- [VulnCheck Advisory: Dolibarr 22.0.0 before 24.0.4 Broken Object-Level Authorization in EventAttendees API](https://www.vulncheck.com/advisories/dolibarr-22.0.0-before-24.0.4-broken-object-level-authorization-in-eventattendees-api) (`third-party-advisory`)

## Affected packages

- `dolibarr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dolibarr+in%3Atitle))
  - 24.0.4@master
  - 23.0.4@release-26.05
  - 24.0.3@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599428
