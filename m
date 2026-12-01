From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: free5GC PCF through 1.4.6 SM Policy Resource Leak via HandleCreateSmPolicyRequest
Date: Tue, 01 Dec 2026 20:54:51 +0000
Message-ID: <596274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596274
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3756)

## [CVE-2026-139871](https://tracker.security.nixos.org/suggestions/by-id/81991) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-139871))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**free5GC PCF through 1.4.6 SM Policy Resource Leak via HandleCreateSmPolicyRequest**
free5GC PCF through 1.4.6 contains a resource leak in HandleCreateSmPolicyRequest that leaves SM policy entries in memory when UDR token retrieval fails. Attackers sending repeated Npcf_SMPolicyControl create requests during an NRF outage can accumulate undeletable policy entries, growing PCF memory until restart.

### References

- https://github.com/free5gc/free5gc/issues/1178 (`issue-tracking`)
- https://github.com/free5gc/pcf/commit/10d877414f5f41e9a8efdcedd521e3c96053adaf (`patch`)
- https://github.com/free5gc/pcf/blob/v1.4.6/internal/sbi/processor/smpolicy.go#L113-L116 (`technical-description`)
- https://github.com/free5gc/pcf/blob/v1.4.6/internal/sbi/processor/smpolicy.go#L380-L385 (`technical-description`)
- [VulnCheck Advisory: free5GC PCF through 1.4.6 SM Policy Resource Leak via HandleCreateSmPolicyRequest](https://www.vulncheck.com/advisories/free5gc-pcf-through-1.4.6-sm-policy-resource-leak-via-handlecreatesmpolicyrequest) (`third-party-advisory`)

## Affected packages

- `free5gc-pcf` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+free5gc-pcf+in%3Atitle))
  - 1.4.6@master
  - 1.4.6@release-26.11

## Affected package maintainers

@felbinger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596274
