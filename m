From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HomeBox: Email Case-Sensitivity Bypass Allows Duplicate Account Creation and Login Denial of Service
Date: Sat, 07 Nov 2026 11:53:12 +0000
Message-ID: <584422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584422
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3382)

## [CVE-2026-85287](https://tracker.security.nixos.org/suggestions/by-id/67006) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-85287))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**HomeBox: Email Case-Sensitivity Bypass Allows Duplicate Account Creation and Login Denial of Service**
HomeBox is a home inventory and organization system. Prior to 0.27.0, POST /api/v1/users/register and the users.email uniqueness constraint treat email addresses as case-sensitive while HomeBox uses a case-insensitive login lookup. An unauthenticated attacker who knows a victim's email can register a differently cased variant, creating duplicate rows that cause login to return 401 for both variants and deny the victim access, while also bypassing the one-account-per-email policy. This issue is fixed in version 0.27.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-xqg9-6xxv-3452](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-xqg9-6xxv-3452) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/fbf8c8505b47c3d46aa6c17f7c657906b5b1b83a](https://github.com/sysadminsmedia/homebox/commit/fbf8c8505b47c3d46aa6c17f7c657906b5b1b83a) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.27.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.27.0) (`x_refsource_MISC`)

## Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle))
  - 0.26.2@master
  - 0.26.2@release-26.05

## Affected package maintainers

@tebriel, @PatrickDaG

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584422
