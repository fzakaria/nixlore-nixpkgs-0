From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: artalk: security issue <= 2.10.1
Date: Tue, 08 Dec 2026 14:06:25 +0000
Message-ID: <599294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599294
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3818)

## [CVE-2026-142327](https://tracker.security.nixos.org/suggestions/by-id/83908) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142327))

**9.1 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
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

**Artalk through 2.10.1 Admin Account Takeover via Social Login and /auth/merge**
Artalk through 2.10.1 contains an authentication bypass vulnerability that allows remote attackers to take over administrator accounts by social login with unverified emails. Attackers can register a provider account with the administrator's email, sign in via OAuth callback, then call /api/v2/auth/merge to inherit administrator rights.

### References

- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/internal/auth/social_register.go#L12-L48 (`technical-description`)
- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/server/handler/auth_merge_apply.go#L60-L82 (`technical-description`)
- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/server/handler/auth_social_login.go#L66-L114 (`technical-description`)
- [VulnCheck Advisory: Artalk through 2.10.1 Admin Account Takeover via Social Login and /auth/merge](https://www.vulncheck.com/advisories/artalk-through-2.10.1-admin-account-takeover-via-social-login-and-auth-merge) (`third-party-advisory`)

## [CVE-2026-142314](https://tracker.security.nixos.org/suggestions/by-id/83570) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142314))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Artalk through 2.10.1 Admin Impersonation via Whitespace-Padded Name in Comments**
Artalk through 2.10.1 contains an authentication bypass vulnerability that allows unauthenticated attackers to post comments as the administrator by padding the admin name with whitespace. Attackers can submit the padded name and admin email to POST /api/v2/comments, evading Dao.IsAdminUserByNameEmail while comments are stored under the administrator account and can alter its displayed name.

### References

- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/internal/dao/query_find.go#L263-L274 (`technical-description`)
- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/internal/dao/query_find_create.go#L62-L77 (`technical-description`)
- https://github.com/ArtalkJS/Artalk/blob/v2.10.1/server/handler/comment_create.go#L180-L233 (`technical-description`)
- [VulnCheck Advisory: Artalk through 2.10.1 Admin Impersonation via Whitespace-Padded Name in Comments](https://www.vulncheck.com/advisories/artalk-through-2.10.1-admin-impersonation-via-whitespace-padded-name-in-comments) (`third-party-advisory`)

## Affected packages

- `artalk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+artalk+in%3Atitle))
  - 2.10.1@master
  - 2.9.1@release-26.05
  - 2.10.1@release-26.11

## Affected package maintainers

@Moraxyc

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599294
