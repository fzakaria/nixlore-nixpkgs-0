From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SABnzbd through 5.1.3 Path Traversal via NZB Propername and Episodename Metadata
Date: Sat, 21 Nov 2026 13:03:59 +0000
Message-ID: <591292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591292
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3594)

## [CVE-2026-133238](https://tracker.security.nixos.org/suggestions/by-id/75689) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133238))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**SABnzbd through 5.1.3 Path Traversal via NZB Propername and Episodename Metadata**
SABnzbd through 5.1.3 contains a path traversal vulnerability in the Sorter that allows attackers to write files outside the Complete folder via crafted propername, episodename or job name (%dn) values. Attackers can supply a malicious NZB with '...' sequences that collapse to '..' after single-pass replacement, moving downloaded files into arbitrary directories writable by SABnzbd.

### References

- [GitHub Security Advisory (GHSA-727m-c877-c8gf)](https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-727m-c877-c8gf) (`vendor-advisory`)
- https://github.com/sabnzbd/sabnzbd/pull/3688 (`issue-tracking`, `patch`)
- https://github.com/sabnzbd/sabnzbd/commit/c90ab4ee593220d58b9e849269fac846517b13bc (`patch`)
- https://github.com/sabnzbd/sabnzbd/blob/5.1.3/sabnzbd/sorting.py#L400-L402 (`technical-description`)
- https://github.com/sabnzbd/sabnzbd/blob/5.1.3/sabnzbd/filesystem.py#L325-L348 (`technical-description`)
- https://github.com/sabnzbd/sabnzbd (`product`)
- [VulnCheck Advisory: SABnzbd through 5.1.3 Path Traversal via NZB Propername and Episodename Metadata](https://www.vulncheck.com/advisories/sabnzbd-through-5.1.3-path-traversal-via-nzb-propername-and-episodename-metadata) (`third-party-advisory`)

## Affected packages

- `sabnzbd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sabnzbd+in%3Atitle))
  - 5.1.3@master
  - 5.1.2@release-26.05

## Affected package maintainers

@jojosch

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591292
