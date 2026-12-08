From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextflow: security issues =<26.10.7
Date: Tue, 08 Dec 2026 14:00:57 +0000
Message-ID: <599274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599274
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3799)

## [CVE-2026-142236](https://tracker.security.nixos.org/suggestions/by-id/83839) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142236))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Nextflow 25.10.6 through 25.10.9 and 26.04.3 through 26.10.7 Auth Login Token Race**
Nextflow 25.10.6 through 25.10.9 and 26.04.3 through 26.10.7 contains a race condition in AuthCommandImpl.saveAuthToConfig that allows local users to read the Seqera Platform access token. Attackers can open seqera-auth.config between its world-readable creation and chmod to 0600, then read the token to act as the victim.

### References

- [VulnCheck Advisory: Nextflow 25.10.6 through 25.10.9 and 26.04.3 through 26.10.7 Auth Login Token Race](https://www.vulncheck.com/advisories/nextflow-25.10.6-through-25.10.9-and-26.04.3-through-26.10.7-auth-login-token-race) (`third-party-advisory`)
- https://github.com/nextflow-io/nextflow/blob/v26.10.7/plugins/nf-tower/src/main/io/seqera/tower/plugin/auth/AuthCommandImpl.groovy#L1089-L1092 (`technical-description`)

## [CVE-2026-142237](https://tracker.security.nixos.org/suggestions/by-id/83199) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142237))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Nextflow through 26.10.7 Race Condition Exposes Secrets via Temporary Secrets File**
Nextflow through 26.10.7 contains a race condition in LocalSecretsProvider.makeTempSecretsFile that allows local users to read pipeline secrets by opening the temporary .nf-<hash>.secrets file before permissions are restricted. Attackers who can traverse the secrets directory can open the file between creation with the process umask and the chmod to 0600, then read plaintext secret exports once written.

### References

- [GitHub Security Advisory (GHSA-4cmm-q94h-8g5j)](https://github.com/nextflow-io/nextflow/security/advisories/GHSA-4cmm-q94h-8g5j) (`related`, `vendor-advisory`)
- [VulnCheck Advisory: Nextflow through 26.10.7 Race Condition Exposes Secrets via Temporary Secrets File](https://www.vulncheck.com/advisories/nextflow-through-26.10.7-race-condition-exposes-secrets-via-temporary-secrets-file) (`third-party-advisory`)
- https://github.com/nextflow-io/nextflow/blob/v26.10.7/modules/nextflow/src/main/groovy/nextflow/secret/LocalSecretsProvider.groovy#L228-L249 (`technical-description`)

## Affected packages

- `nextflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nextflow+in%3Atitle))
  - 26.10.5@master
  - 25.10.2@release-26.05
  - 26.10.5@release-26.11

## Affected package maintainers

@pjones, @David-Moody, @Etjean, @mulatta

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599274
