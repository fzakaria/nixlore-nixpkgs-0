From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proftpd: security issues =< 1.3.9f
Date: Tue, 08 Dec 2026 15:52:08 +0000
Message-ID: <599399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599399
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3879)

## [CVE-2026-145552](https://tracker.security.nixos.org/suggestions/by-id/86049) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145552))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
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

**ProFTPD through 1.3.9f and 1.3.10rc6 DefaultRoot and Limit Bypass via mod_auth.c**
ProFTPD through 1.3.9f and 1.3.10rc1 through 1.3.10rc6 contains an access control bypass vulnerability in setup_env() of modules/mod_auth.c. It allows authenticated users to escape DefaultRoot confinement because stale session.chroot_path state persists after a refused anonymous login. Attackers with valid ordinary account credentials can trigger a refused anonymous login, then retry USER/PASS on the same control connection. This lets them read or write files in directories denied by <Limit ALL> DenyAll policies, subject to the account's operating system permissions.

### References

- https://github.com/proftpd/proftpd/pull/2535 (`patch`, `issue-tracking`)
- https://github.com/proftpd/proftpd/commit/695a8cd7fd68746ecc4bc4aa38ea92c2f3312217 (`patch`)
- https://github.com/proftpd/proftpd/commit/f39d3d711edc135843692f0634645eafe747900b (`patch`)
- https://github.com/proftpd/proftpd/blob/d06d978448e2f58007873f30ac14ce74873b00ae/modules/mod_auth.c#L2033-L2042 (`technical-description`)
- [VulnCheck Advisory: ProFTPD through 1.3.9f and 1.3.10rc6 DefaultRoot and Limit Bypass via mod_auth.c](https://www.vulncheck.com/advisories/proftpd-through-1.3-9f-and-1.3-10rc6-defaultroot-and-limit-bypass-via-mod-auth-c) (`third-party-advisory`)

## [CVE-2026-145555](https://tracker.security.nixos.org/suggestions/by-id/86255) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145555))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**ProFTPD 1.3.6rc1 through 1.3.9f and 1.3.10rc6 TimeoutLogin Bypass via HOST**
ProFTPD 1.3.6rc1 through 1.3.9f and 1.3.10rc1 through 1.3.10rc6 contains a login timeout bypass vulnerability in modules/mod_auth.c that allows unauthenticated attackers to evade TimeoutLogin by sending repeated HOST commands. Attackers can periodically switch between name-based virtual hosts to reset the login timer, holding server processes open indefinitely and preventing mod_ban login-timeout events.

### References

- https://github.com/proftpd/proftpd/pull/2532 (`issue-tracking`, `patch`)
- https://github.com/proftpd/proftpd/commit/2fb9acc6c32a1dac6fa787e9d9f7cef60db71cf3 (`patch`)
- https://github.com/proftpd/proftpd/commit/69dda27195e61d39183ba5669abd0a19d2960d2b (`patch`)
- https://github.com/proftpd/proftpd/blob/d06d978448e2f58007873f30ac14ce74873b00ae/modules/mod_auth.c#L237-L242 (`technical-description`)
- [VulnCheck Advisory: ProFTPD 1.3.6rc1 through 1.3.9f and 1.3.10rc6 TimeoutLogin Bypass via HOST](https://www.vulncheck.com/advisories/proftpd-1.3-6rc1-through-1.3-9f-and-1.3-10rc6-timeoutlogin-bypass-via-host) (`third-party-advisory`)

## [CVE-2026-145553](https://tracker.security.nixos.org/suggestions/by-id/85958) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145553))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**ProFTPD through 1.3.9f and 1.3.10rc6 mod_auth_pam Authentication Bypass via Overlong Username**
ProFTPD through 1.3.9f and 1.3.10rc1 through 1.3.10rc6 contains an authentication bypass in mod_auth_pam that ignores authoritative AuthOrder settings for overlong usernames on BSD platforms. Remote users with names exceeding MAXLOGNAME and valid fallback credentials, such as AuthUserFile, can skip mandatory PAM controls and obtain FTP sessions.

### References

- https://github.com/proftpd/proftpd/pull/2531 (`patch`, `issue-tracking`)
- https://github.com/proftpd/proftpd/commit/745015eb683e11a955bb7049294b3ab03c40dca0 (`patch`)
- https://github.com/proftpd/proftpd/commit/a216cc465c55ceef7b7d7e70e26d2659adba0c73 (`patch`)
- https://github.com/proftpd/proftpd/blob/d06d978448e2f58007873f30ac14ce74873b00ae/modules/mod_auth_pam.c#L280-L293 (`technical-description`)
- [VulnCheck Advisory: ProFTPD through 1.3.9f and 1.3.10rc6 mod_auth_pam Authentication Bypass via Overlong Username](https://www.vulncheck.com/advisories/proftpd-through-1.3-9f-and-1.3-10rc6-mod-auth-pam-authentication-bypass-via-overlong-username) (`third-party-advisory`)

## [CVE-2026-145554](https://tracker.security.nixos.org/suggestions/by-id/86243) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145554))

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

**ProFTPD through 1.3.9f and 1.3.10rc6 Limit Bypass via OPTS_MLST Command**
ProFTPD through 1.3.9f and 1.3.10rc1 through 1.3.10rc6 contains an authorization bypass vulnerability that allows remote clients to evade <Limit OPTS_MLST> restrictions by directly issuing the internal OPTS_MLST command. Because cmd_loop() dispatches underscore-bearing internal commands and skips the dir_check() in core_opts(), authenticated users can change MLST facts to obtain withheld file owner, group, and permission data.

### References

- https://github.com/proftpd/proftpd/pull/2530 (`patch`, `issue-tracking`)
- https://github.com/proftpd/proftpd/commit/2ca5bc173b78598eb656e32cf608c14d3b9cc5d0 (`patch`)
- https://github.com/proftpd/proftpd/commit/ddade2261de9bb06d4613b704b54f20a69fb25ca (`patch`)
- https://github.com/proftpd/proftpd/blob/d06d978448e2f58007873f30ac14ce74873b00ae/modules/mod_facts.c#L2318 (`technical-description`)
- [VulnCheck Advisory: ProFTPD through 1.3.9f and 1.3.10rc6 Limit Bypass via OPTS_MLST Command](https://www.vulncheck.com/advisories/proftpd-through-1.3-9f-and-1.3-10rc6-limit-bypass-via-opts-mlst-command) (`third-party-advisory`)
- https://github.com/proftpd/proftpd/blob/d06d978448e2f58007873f30ac14ce74873b00ae/modules/mod_core.c#L6559-L6572 (`technical-description`)

## Affected packages

- `proftpd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+proftpd+in%3Atitle))
  - 1.3.9e@master
  - 1.3.9e@release-26.05
  - 1.3.9e@release-26.11

## Affected package maintainers

@leona-ya, @osnyx

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599399
