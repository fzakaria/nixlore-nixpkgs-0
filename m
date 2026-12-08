From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traccar 5.5 before 6.18.0 Login Denial of Service via LoginService.login
Date: Tue, 08 Dec 2026 14:20:19 +0000
Message-ID: <599353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599353
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3866)

## [CVE-2026-144618](https://tracker.security.nixos.org/suggestions/by-id/85408) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144618))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Traccar 5.5 before 6.18.0 Login Denial of Service via LoginService.login**
Traccar 5.5 before 6.18.0 contains a login field collision vulnerability in LoginService.login that allows authenticated non-administrator users to lock other users out of password login by setting their login to a victim's email. Attackers can update their own login through PUT /api/users/{id} so the victim's password checks against the attacker's record via POST /api/session or HTTP Basic authentication.

### References

- [Traccar v6.18.0 Release Notes](https://github.com/traccar/traccar/releases/tag/v6.18.0) (`release-notes`)
- https://github.com/traccar/traccar/commit/b5214393c5a33f2f8e043a887721a29da154cbc1 (`patch`)
- [VulnCheck Advisory: Traccar 5.5 before 6.18.0 Login Denial of Service via LoginService.login](https://www.vulncheck.com/advisories/traccar-5.5-before-6.18.0-login-denial-of-service-via-loginservice-login) (`third-party-advisory`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/api/security/LoginService.java#L123-L141 (`technical-description`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/api/security/PermissionsService.java#L180-L185 (`technical-description`)

## Affected packages

- `traccar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+traccar+in%3Atitle))
  - 6.18.0@master
  - 6.17.0@release-26.05
  - 6.18.0@release-26.11

## Affected package maintainers

@ungeskriptet, @frederictobiasc

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599353
