From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tusd before 2.10.3 Unauthenticated Data Deletion via gcsstore Termination ID Prefix
Date: Tue, 08 Dec 2026 15:54:00 +0000
Message-ID: <599408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599408
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3887)

## [CVE-2026-144622](https://tracker.security.nixos.org/suggestions/by-id/85593) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144622))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**tusd before 2.10.3 Unauthenticated Data Deletion via gcsstore Termination ID Prefix**
tusd before 2.10.3 contains an improper access control vulnerability in the gcsstore backend that allows unauthenticated attackers to delete other uploads' data by ID prefix. Attackers can send DELETE requests to /files/ with short IDs like single hex characters to remove data and chunks of every upload in the bucket.

### References

- [tusd v2.10.3 Release Notes](https://github.com/tus/tusd/releases/tag/v2.10.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-xgf2-wxx4-3r42)](https://github.com/tus/tusd/security/advisories/GHSA-xgf2-wxx4-3r42) (`vendor-advisory`)
- https://github.com/tus/tusd/blob/v2.10.2/pkg/gcsstore/gcsstore.go#L308-L329 (`technical-description`)
- https://github.com/tus/tusd/commit/9e2861ba4a36cdfd33fab51e9495dcf597261556 (`patch`)
- https://github.com/tus/tusd/blob/v2.10.2/pkg/handler/unrouted_handler.go#L1221-L1234 (`technical-description`)
- [VulnCheck Advisory: tusd before 2.10.3 Unauthenticated Data Deletion via gcsstore Termination ID Prefix](https://www.vulncheck.com/advisories/tusd-before-2.10.3-unauthenticated-data-deletion-via-gcsstore-termination-id-prefix) (`third-party-advisory`)

## Affected packages

- `tusd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tusd+in%3Atitle))
  - 2.10.4@master
  - 2.9.2@release-26.05
  - 2.10.2@release-26.11

## Affected package maintainers

@nh2, @kalbasit, @Acconut, @kvz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599408
